From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Tue, 23 Jan 2024 10:49:02 +0000
Message-ID: <272480.c1905779566@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1905779566
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz
```
$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.73-hardened1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - nixpkgs: `not found`
 ```
Here is my podman config:
https://github.com/tcurdt/nixcfg/blob/main/modules/podman.nix#L9

Which is pretty barebones:
```
  virtualisation = {
    containers.enable = true;
    oci-containers.backend = "podman";

    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };

  };
```
I am running the following test pod:
```
apiVersion: v1
kind: Pod
metadata:
  name: live
spec:
  containers:

  - name: shell1
    image: alpine
    args: ["tail", "-f", "/dev/null"]
    securityContext:
      capabilities:
        add: ["NET_RAW"]
    ports:
      - containerPort: 80
        hostPort: 8080
        hostIP: 127.0.0.1

  - name: shell2
    image: alpine
    args: ["tail", "-f", "/dev/null"]
    securityContext:
      capabilities:
        add: ["NET_RAW"]
    ports:
      - containerPort: 80
        hostPort: 8081
        hostIP: 127.0.0.1

# podman play kube ./one.yaml
```
Which starts the dns resolver
```
ss -ntulp | grep aard
udp   UNCONN 0      0          10.89.0.1:53        0.0.0.0:*    users:(("aardvark-dns",pid=8996,fd=9))
```
But the it's still not usable from within the pod
```
podman exec -it live-shell1 sh
/ # nslookup google.de
;; connection timed out; no servers could be reached

/ # cat /etc/resolv.conf 
search dns.podman
nameserver 10.89.0.1
options edns0
/ # exit
```
Maybe the "kube" uses another network?

I also tried
```
  networking.firewall.trustedInterfaces = [ "podman0" ];
  networking.firewall.interfaces.podman0.allowedUDPPorts = [ 53 ];
```
but that didn't make a difference.

This is what the firewall looks like:
```
$ iptables -S
-P INPUT ACCEPT
-P FORWARD ACCEPT
-P OUTPUT ACCEPT
-N NETAVARK_FORWARD
-N NETAVARK_ISOLATION_2
-N NETAVARK_ISOLATION_3
-N nixos-drop
-N nixos-fw
-N nixos-fw-accept
-N nixos-fw-log-refuse
-N nixos-fw-refuse
-A INPUT -j nixos-fw
-A FORWARD -m comment --comment "netavark firewall plugin rules" -j NETAVARK_FORWARD
-A NETAVARK_FORWARD -d 10.89.0.0/24 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A NETAVARK_FORWARD -s 10.89.0.0/24 -j ACCEPT
-A NETAVARK_ISOLATION_3 -o podman1 -j DROP
-A NETAVARK_ISOLATION_3 -j NETAVARK_ISOLATION_2
-A nixos-drop -j DROP
-A nixos-fw -i lo -j nixos-fw-accept
-A nixos-fw -m conntrack --ctstate RELATED,ESTABLISHED -j nixos-fw-accept
-A nixos-fw -p tcp -m tcp --dport 22 -j nixos-fw-accept
-A nixos-fw -p icmp -m icmp --icmp-type 8 -j nixos-fw-accept
-A nixos-fw -j nixos-fw-log-refuse
-A nixos-fw-accept -j ACCEPT
-A nixos-fw-log-refuse -m pkttype ! --pkt-type unicast -j nixos-fw-refuse
-A nixos-fw-log-refuse -j nixos-fw-refuse
-A nixos-fw-refuse -j DROP

$ iptables -L INPUT -v -n
Chain INPUT (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         
   44  3144 nixos-fw   0    --  *      *       0.0.0.0/0            0.0.0.0/0    
 ```
Cross Checking the interfaces I found that there is no `podman0`
```
ip a s
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: enp0s1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc cake state UP group default qlen 1000
    link/ether 72:1d:a8:6d:41:f4 brd ff:ff:ff:ff:ff:ff
    inet 192.168.70.3/24 brd 192.168.70.255 scope global dynamic noprefixroute enp0s1
       valid_lft 67558sec preferred_lft 56758sec
    inet6 fdf7:625:925f:6294:1cb4:25e4:25cc:950/64 scope global temporary dynamic 
       valid_lft 542754sec preferred_lft 23806sec
    inet6 fdf7:625:925f:6294:701d:a8ff:fe6d:41f4/64 scope global dynamic mngtmpaddr noprefixroute 
       valid_lft 2591892sec preferred_lft 604692sec
    inet6 fe80::701d:a8ff:fe6d:41f4/64 scope link 
       valid_lft forever preferred_lft forever
5: podman1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether ca:5a:6f:22:3b:f7 brd ff:ff:ff:ff:ff:ff
    inet 10.89.0.1/24 brd 10.89.0.255 scope global podman1
       valid_lft forever preferred_lft forever
    inet6 fe80::e82e:81ff:fe6f:d149/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
6: veth0@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master podman1 state UP group default qlen 1000
    link/ether 32:1b:fd:f3:ec:78 brd ff:ff:ff:ff:ff:ff link-netns netns-faff1609-b85c-fa14-960f-84b2dd377649
    inet 169.254.181.27/16 brd 169.254.255.255 scope global noprefixroute veth0
       valid_lft forever preferred_lft forever
    inet6 fe80::301b:fdff:fef3:ec78/64 scope link 
       valid_lft forever preferred_lft forever
    inet6 fe80::54e2:ecff:fe9a:c031/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
```
So I tried with
```
  networking.firewall.trustedInterfaces = [ "podman1" ];
  networking.firewall.interfaces.podman1.allowedUDPPorts = [ 53 ];
```
which made it work.

But IMO that's something the podman package should do automatically.
