From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:12:34 +0000
Message-ID: <269452.rc1404395762@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404395762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -571,18 +587,14 @@ in
> [...]
> +          (cfgZfs.modulePackage.override { inherit (cfgZfs) removeLinuxDRM; })
>          ];
>        };
>  
>        boot.initrd = mkIf inInitrd {
> -        kernelModules = [ "zfs" ] ++ optional (!cfgZfs.enableUnstable) "spl";
> +        # spl has been removed in ≥ 2.2.0.
> +        kernelModules = [ "zfs" ] ++ lib.optional (lib.versionAtLeast version "2.2.0") "spl";

```suggestion
        kernelModules = [ "zfs" ] ++ lib.optional (lib.versionOlder "2.2.0" version) "spl";
```
I was really confused about this. According to the docs the first argument is what we are checking for and the second the variable which also makes in my brain much more sense https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L686-L706

Also before the condition was intuitively not matching the comment which it is now.
