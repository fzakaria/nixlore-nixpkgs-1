From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Fri, 18 Oct 2024 13:28:34 +0000
Message-ID: <340763.rc1806494450@nixpkgs.nixlore.dev>
In-Reply-To: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1806494450
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -73,10 +76,22 @@ let
> [...]
> +          If the filesystem is `neededForBoot`, this will be prefixed with `/sysroot`,
> +          unless `prefixWithSysroot` is set to `false`.
> +
>            This MUST be set if you set `upperdir`.
>          '';
>        };
>  
> +      prefixWithSysroot = lib.mkOption {

This sounds a little convoluted but I don't find the current name really explains what it does and it also is not strictly correct (because in the scripted initrd, the path is prefixed with `mnt-root` instead of `sysroot`.

```suggestion
      underlyingDirectoriesOnRealRoot = lib.mkOption {
```
