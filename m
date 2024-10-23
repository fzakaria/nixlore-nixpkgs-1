From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal with podman
Date: Wed, 23 Oct 2024 14:48:37 +0000
Message-ID: <349800.c2432482099@nixpkgs.nixlore.dev>
In-Reply-To: <349800@nixpkgs.nixlore.dev>
References: <349800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349800#issuecomment-2432482099
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know what the above talks about, but I think I have a similar problem with `podman` and `netavark`.

```nix
virtualisation = {
  podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
  };
  containers = {
    enable = true;
    storage.settings = {
      storage = {
        driver = lib.mkForce "btrfs";
        graphroot = "/var/lib/containers/storage";
        runroot = "/run/containers/storage";
      };
    };
  };
  oci-containers = {
    backend = "podman";
    containers."name" = {
      /* other container specific options */
      extraOptions = [
        "--network" "server"
        "--ip" "172.23.69.42"
        "--ip6" "fd00:172:23::abcd:42"
      ];
    };
  };
};
environment.etc = {
  "containers/networks/server.json" = {
    source = "${self}/files/linux-root/etc/containers/networks/server.json";
  };
};
```
If interested also see [files/linux-root/etc/containers/networks/server.json](https://github.com/Keksgesicht/nixos-config/blob/cdc040057c2d67a106e38ae53c7b2aebd7231474/files/linux-root/etc/containers/networks/server.json), but potentially unrelated as you will see.

All the containers/podman systemd units complain about that `netavark` could not run:
```bash
ip6tables -t nat -A NETAVARK-HOSTPORT-SETMARK -j MARK --set-xmark 0x2000/0x2000
```
The full message is something like:
```
podman-name-start[1234]: Error: netavark: unable to append rule '-j MARK  --set-xmark 0x2000/0x2000' to table 'nat': code: 2, msg: Warning: Extension MARK revision 0 not supported, missing kernel module?
podman-name-start[1234]: ip6tables v1.8.10 (nf_tables): unknown option "--set-xmark"
podman-name-start[1234]: Try `ip6tables -h' or 'ip6tables --help' for more information.
```

I can confirm that by running this myself in a shell. First I thought maybe `podman` or `ip6tables` got updated, but:
```
> ls -la /nix/var/nix/profiles/system-*-link/sw/bin/podman
/nix/var/nix/profiles/system-351-link/sw/bin/podman -> /nix/store/c0fgqqxmh0q1xba4shhhxpn4v0h49bq7-podman-5.2.3/bin/podman
/nix/var/nix/profiles/system-352-link/sw/bin/podman -> /nix/store/c0fgqqxmh0q1xba4shhhxpn4v0h49bq7-podman-5.2.3/bin/podman
/nix/var/nix/profiles/system-353-link/sw/bin/podman -> /nix/store/c0fgqqxmh0q1xba4shhhxpn4v0h49bq7-podman-5.2.3/bin/podman
/nix/var/nix/profiles/system-354-link/sw/bin/podman -> /nix/store/c0fgqqxmh0q1xba4shhhxpn4v0h49bq7-podman-5.2.3/bin/podman

> ls -la /nix/var/nix/profiles/system-*-link/sw/bin/ip6tables 
/nix/var/nix/profiles/system-351-link/sw/bin/ip6tables -> /nix/store/zpl4wlvc9a4ziq7b6ccrpxzn5mwc3frn-iptables-1.8.10/bin/ip6tables
/nix/var/nix/profiles/system-352-link/sw/bin/ip6tables -> /nix/store/zpl4wlvc9a4ziq7b6ccrpxzn5mwc3frn-iptables-1.8.10/bin/ip6tables
/nix/var/nix/profiles/system-353-link/sw/bin/ip6tables -> /nix/store/zpl4wlvc9a4ziq7b6ccrpxzn5mwc3frn-iptables-1.8.10/bin/ip6tables
/nix/var/nix/profiles/system-354-link/sw/bin/ip6tables -> /nix/store/zpl4wlvc9a4ziq7b6ccrpxzn5mwc3frn-iptables-1.8.10/bin/ip6tables

> realpath $commands[ip6tables]
/nix/store/zpl4wlvc9a4ziq7b6ccrpxzn5mwc3frn-iptables-1.8.10/bin/xtables-nft-multi
```
The only related thing to the error message I could see is:
```
/nix/var/nix/profiles/system-351-link/kernel -> /nix/store/xgd7lxfszx4bb6cs3617m2z5f8jy9a8j-linux-6.11.3/bzImage
/nix/var/nix/profiles/system-352-link/kernel -> /nix/store/xgd7lxfszx4bb6cs3617m2z5f8jy9a8j-linux-6.11.3/bzImage
/nix/var/nix/profiles/system-353-link/kernel -> /nix/store/xgd7lxfszx4bb6cs3617m2z5f8jy9a8j-linux-6.11.3/bzImage
/nix/var/nix/profiles/system-354-link/kernel -> /nix/store/871znpzz4y7z5l8jpmv2dp5y7r80iz66-linux-6.11.4/bzImage
```

Another system of mine runs `nixos-24.05` and the _LTS kernel_ (`pkgs.linuxPackages`) instead of the system above with`nixos-unstable` and the _latest kernel_ (`pkgs.linuxPackages_latest`). Also, the only thing that changed on the system was kernel _6.6.56_ got upgraded to _6.6.57_. So what changed between linux kernel _6.11.3_ and _6.11.4_ and is there any other NixOS specific thing what changed recently or is it really a kernel regression?
