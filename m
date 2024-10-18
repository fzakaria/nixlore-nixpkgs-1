From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Fri, 18 Oct 2024 13:29:10 +0000
Message-ID: <340763.rc1806495271@nixpkgs.nixlore.dev>
In-Reply-To: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1806495271
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -73,10 +76,22 @@ let
> [...]
>  
> +      prefixWithSysroot = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          If enabled, `lowerdir`, `upperdir` and `workdir` will be prefixed with `/sysroot`.
> +
> +          Disabling this can be useful to mount paths from the initrd root into the real root.

```suggestion
          Disabling this can be useful to create on overlay over directories which aren't on the real root.
```
