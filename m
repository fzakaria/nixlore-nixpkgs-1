From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Sun, 25 Aug 2024 17:01:29 +0000
Message-ID: <293017.rc1730396177@nixpkgs.nixlore.dev>
In-Reply-To: <293017.patch.dc9b0cd3f152@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev> <293017.patch.dc9b0cd3f152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#discussion_r1730396177
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -490,6 +490,8 @@ in {
>  
>      rust-out-of-tree-module = if lib.versionAtLeast kernel.version "6.7" then callPackage ../os-specific/linux/rust-out-of-tree-module { } else null;
>  
> +    tuxedo-drivers = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-drivers { } else null;
> +
>      tuxedo-keyboard = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-keyboard { } else null;

the `tuxedo-keyboard` kernel module was not removed from this file, is this planned for the next step?
