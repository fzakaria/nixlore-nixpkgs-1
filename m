From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 14:21:11 +0000
Message-ID: <281819.c1913613154@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913613154
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled systemd-resolved, and it kind-of still works:

```
$ ping htpc.local
PING htpc.local (192.168.4.89) 56(84) bytes of data.
64 bytes from htpc.int.bjornfor.name (192.168.4.89): icmp_seq=1 ttl=64 time=1.98 ms
64 bytes from htpc.int.bjornfor.name (192.168.4.89): icmp_seq=2 ttl=64 time=3.77 ms
64 bytes from htpc.int.bjornfor.name (192.168.4.89): icmp_seq=3 ttl=64 time=1.64 ms
64 bytes from htpc.int.bjornfor.name (192.168.4.89): icmp_seq=4 ttl=64 time=3.05 ms
```

But you'll notice that ping now does not print `htpc.local`, but `htpc.int.bjornfor.name`, which is the FQDN for the machine, as defined by dnsmasq on my router/dns/dhcp server. Maybe if I had a "stupid" home WiFi/router device it'd break?

Another data point, my nss-mdns store path contains libraries with 4, 6 and no version number:

```
$ nix-store -qR /run/current-system | grep nss-mdns
/nix/store/fzs9p71bl5b112221vpi3q2xn7iydqbx-nss-mdns-0.15.1
$ ls -l /nix/store/fzs9p71bl5b112221vpi3q2xn7iydqbx-nss-mdns-0.15.1/lib/
total 144
-r-xr-xr-x 1 root root 21904 Jan  1  1970 libnss_mdns4_minimal.so.2
-r-xr-xr-x 1 root root 21904 Jan  1  1970 libnss_mdns4.so.2
-r-xr-xr-x 1 root root 21904 Jan  1  1970 libnss_mdns6_minimal.so.2
-r-xr-xr-x 1 root root 21904 Jan  1  1970 libnss_mdns6.so.2
-r-xr-xr-x 1 root root 21896 Jan  1  1970 libnss_mdns_minimal.so.2
-r-xr-xr-x 1 root root 21896 Jan  1  1970 libnss_mdns.so.2
```
