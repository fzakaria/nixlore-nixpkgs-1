From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 19:09:08 +0000
Message-ID: <286176.rc1477423354@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477423354
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +    if config.boot.initrd.systemd.enable && (utils.fsNeededForBoot fs) then
> +      "/sysroot"
> +    else
> +      "";
> +
> +  # Returns a service that creates the required directories before the mount is
> +  # created.
> +  preMountService = _name: fs:

My first question was how do we make sure this service is executed before the mount? It's not clear to me.

However then I just also had a shower-thought. Mount units are `systemd.exec` units; so instead of using a service that runs before the mount we could just add

```
mounts.${utils.escapeSystemdPath fs.mountPoint}.mountConfig.StateDirectory = [ "upperdir" "workdir" ];
```

and then have the upperdir and workdir settings be `/var/lib/${mountName}/{upperdir,workdir}`

Then we don't need a separate service for this. Systemd will make sure those directories exist before the mount is done
