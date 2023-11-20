From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Mon, 20 Nov 2023 14:44:54 +0000
Message-ID: <268552.c1819200790@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1819200790
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels like the deprecation of it dates of 2018. The “failure, or forcing to explicitly set it is more recent.
> 
> How is you docker configuration in nixos ? I think the only workaround here is to use the modules options to explicitly set the storage driver to “devicemapper” on your setup to make the docker daemon able to start or explicitly using the zfs device driver ? (https://docs.docker.com/storage/storagedriver/zfs-driver/#configure-docker-with-the-zfs-storage-driver)

@vdemeester 

That's my configuration, nothing too special:

```nix
      virtualisation.docker = {
        enable = true;
        enableOnBoot = true;
        autoPrune.enable = true;
        daemon.settings = {
          insecure-registries = [
             # ...
          ];
          dns = ...;
        };
      };
```

I added `storageDriver = "zfs"` on that particular system, and made sure I had [backed-up images and containers](https://docs.docker.com/storage/storagedriver/select-storage-driver/#check-your-current-storage-driver) I needed, because they'd be  gone after the switch. The last traces of the `devicemapper` backend are already gone from moby:master, so explicit `devicemapper` is not going to be a workaround for long.

I wonder why docker used `devicemapper` in the first place. It should try a bunch of storage drivers and use the first one working. For me, that should be "zfs", without the need for specifying it explicitly. Something is not having sensible defaults here, no idea if it's the nixos-module or docker itself.
