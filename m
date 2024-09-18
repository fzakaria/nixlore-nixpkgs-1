From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Wed, 18 Sep 2024 14:26:30 +0000
Message-ID: <336633.rc1765164788@nixpkgs.nixlore.dev>
In-Reply-To: <336633.patch.1790f7b4c3b7@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev> <336633.patch.1790f7b4c3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#discussion_r1765164788
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -488,7 +488,7 @@ in {
>  
>      rust-out-of-tree-module = if lib.versionAtLeast kernel.version "6.7" then callPackage ../os-specific/linux/rust-out-of-tree-module { } else null;
>  
> -    tuxedo-keyboard = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-keyboard { } else null;
> +    tuxedo-driver = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-driver { } else null;

As you renamed the package here, could you add an alias to block at line 608, in-case someone didn't use the module.
Something like this:
```
tuxedo-keyboard = self.tuxedo-drivers;
```
