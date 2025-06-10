From: "ajuch" <ajuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: use a static user
Date: Tue, 10 Jun 2025 19:17:33 +0000
Message-ID: <415304.c2960345476@nixpkgs.nixlore.dev>
In-Reply-To: <415304@nixpkgs.nixlore.dev>
References: <415304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415304#issuecomment-2960345476
X-GitHub-Login: ajuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it on my host system, but of course NixOS reused the existing pinchflat user:

```
sudo nixos-rebuild -I nixpkgs=https://github.com/charludo/nixpkgs/archive/refs/heads/pinchflat-static-user.zip switch
unpacking 'https://github.com/charludo/nixpkgs/archive/refs/heads/pinchflat-static-user.zip' into the Git cache...
building Nix...
building the system configuration...
these 30 derivations will be built:
  /nix/store/015ksv6za8w52s1pyn531p288sigmyq6-lazy-options.json.drv

...

activating the configuration...
reviving group 'pinchflat' with GID 327
setting up /etc...
restarting systemd...
reloading user units for andreas...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service, systemd-udevd.service
starting the following units: cups.socket, udisks2.service
the following new units were started: pinchflat.service, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
Done. The new configuration is /nix/store/jmzg5b8p8qnwj0pzn2vcvibh6gdwfbbl-nixos-system-andreas-ryzen-25.11pre-git
```

Then I tried it using NixOS containers by specifying this in my configuration.nix:

```nix
  containers.pinchflat-test = {
    autoStart = true;
    config = { config, pkgs, lib, ... }: {
      time.timeZone = "Europe/Vienna";

      services.pinchflat = {
        enable = true;
        selfhosted = true;
        mediaDir = "/srv/pinchflat";
      };
    };
  };
```

After switching to the new config using `sudo nixos-rebuild -I nixpkgs=https://github.com/charludo/nixpkgs/archive/refs/heads/pinchflat-static-user.zip switch`, the random group was present in the container:

```
cat /var/lib/nixos-containers/pinchflat-test/etc/passwd 
root:x:0:0:System administrator:/root:/run/current-system/sw/bin/bash
messagebus:x:4:4:D-Bus system message bus daemon user:/run/dbus:/run/current-system/sw/bin/nologin
systemd-coredump:x:151:996::/var/empty:/run/current-system/sw/bin/nologin
systemd-network:x:152:152::/var/empty:/run/current-system/sw/bin/nologin
systemd-resolve:x:153:153::/var/empty:/run/current-system/sw/bin/nologin
systemd-oom:x:997:995:systemd-oomd service user:/var/empty:/run/current-system/sw/bin/nologin
pinchflat:x:998:998::/var/empty:/run/current-system/sw/bin/nologin
nscd:x:999:999::/var/empty:/run/current-system/sw/bin/nologin
nixbld1:x:30001:30000:Nix build user 1:/var/empty:/run/current-system/sw/bin/nologin
nixbld2:x:30002:30000:Nix build user 2:/var/empty:/run/current-system/sw/bin/nologin
```

I created `/srv/pinchflat`and chowned it to `998:998`, restarted the container and added a video source with the web interface. After this, `/var/lib/nixos-containers/pinchflat-test/srv/pinchflat` was populated with videos, so it worked!
