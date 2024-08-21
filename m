From: "rsareth" <rsareth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS SSM agent can not get instance credentials when any docker container is running
Date: Wed, 21 Aug 2024 19:14:53 +0000
Message-ID: <330622.c2302827972@nixpkgs.nixlore.dev>
In-Reply-To: <330622@nixpkgs.nixlore.dev>
References: <330622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330622#issuecomment-2302827972
X-GitHub-Login: rsareth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to find some information hoping to help the troubleshooting. I just wanted to run Jenkins LTS in a docker image like this:
```nix
  virtualisation.oci-containers = {
    backend = "docker";
    containers = {
      jenkins-service = {
        image = "jenkins/jenkins:lts-jdk21";
        autoStart = true;
        ports = ["8080:8080"];
        volumes = [
          "/var/lib/jenkins:/var/lib/jenkins"
        ];
        extraOptions = [
          "--user=jenkins:jenkins"
          "--cpus=6"
          "--memory=24g"
        ];
      };
    };
  };
```
My observation is that new network interface is created:
```shell
$ route
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
[...]
169.254.0.0     0.0.0.0         255.255.0.0     U     1039   0        0 veth2581bb0 # <---- This new network interface created by docker itself
172.17.0.0      0.0.0.0         255.255.0.0     U     0      0        0 docker0
```
What bothers is the ip address on the destination. I don't understand why!

And in traceroute, I am seeing this:
```shell
---> Wed Aug 21 07:09:35 PM UTC 2024
traceroute to 169.254.169.254 (169.254.169.254), 30 hops max, 60 byte packets
 1  instance-data.eu-west-1.compute.internal (169.254.169.254)  0.222 ms  4.796 ms * # <--- Before the new network interface appeared


---> Wed Aug 21 07:09:36 PM UTC 2024
traceroute to 169.254.169.254 (169.254.169.254), 30 hops max, 60 byte packets
 1  ip-10-1-103-182.eu-west-1.compute.internal (169.254.121.226)  3100.814 ms !H  3100.779 ms !H  3100.773 ms !H # <--- After the new network interface appeared
```
And according to the nixos-options, I have this:
```shell
$ nixos-option virtualisation.docker.daemon.settings
Value:
{
  group = "docker";
  hosts = [ "fd://" ];
  live-restore = true;
  log-driver = "journald";
}

Default:
{ }

Type:
"JSON value"

Example:
{
  fixed-cidr-v6 = "fd00::/80";
  ipv6 = true;
}

Description:
''
  Configuration for docker daemon. The attributes are serialized to JSON used as daemon.conf.
  See https://docs.docker.com/engine/reference/commandline/dockerd/#daemon-configuration-file
''

Declared by:
[ "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/docker.nix" ]

Defined by:
[ "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/docker.nix" ]
```
I am not comfortable on network subject but it seems that this new network interface is messing with the routing on the machine when the docker image is using a bridge network instead of host network!
