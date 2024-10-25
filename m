From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 25 Oct 2024 05:39:54 +0000
Message-ID: <336988.c2436888088@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2436888088
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj seems like it also needs`"/proc/sys/net/ipv4"` added to `ReadWritePaths`? Without that, my IPV4-only setup fails like so:
```
Oct 25 16:27:32 fracture systemd[1]: Starting DHCP Client...
Oct 25 16:27:32 fracture dhcpcd[2651]: dhcpcd-10.0.6 starting
Oct 25 16:27:32 fracture dhcpcd[2653]: dev: loaded udev
Oct 25 16:27:32 fracture dhcpcd[2653]: enp1s0: if_init: Read-only file system
Oct 25 16:27:32 fracture dhcpcd[2653]: enp1s0: if_init: Read-only file system
Oct 25 16:27:32 fracture dhcpcd[2653]: no valid interfaces found
Oct 25 16:27:32 fracture dhcpcd[2653]: no valid interfaces found
Oct 25 16:27:48 fracture dhcpcd[2653]: received SIGTERM, stopping
Oct 25 16:27:48 fracture dhcpcd[2653]: dhcpcd exited
```

Also, even with that added:
```
Oct 25 16:27:54 fracture dhcpcd[2969]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/sbin/.resolvconf-wrapped: line 945: /run/resolvconf/metrics/0001002 enp1s0.dhcp: Permission denied
```

It appears the metrics sub-directory doesn't have the group and permissions needed to enable this:
```
shados@fracture[~] λ ls -lah /run/resolvconf
total 0
drwxrwxr-x  4 root resolvconf  80 Oct 25 16:27 .
drwxr-xr-x 33 root root       920 Oct 25 16:27 ..
drwxrwxr-x  2 root resolvconf  80 Oct 25 16:27 interfaces
drwxr-xr-x  2 root root        60 Oct 25 16:25 metrics
```
