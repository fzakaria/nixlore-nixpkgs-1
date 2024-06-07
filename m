From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 03:39:37 +0000
Message-ID: <317772.rc1630596158@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630596158
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

> And I'm specifically asking whether removing the _hardcoded_ part here actually helps making any command work.

Both commands seem to work until Darwin fails with the `stdenv.isLinux` assert fails. I've pushed a fix to not include the NixOS stuff outside on Darwin (using `--all-systems`). With the hardcoded value (and removing `--all-systems`), it tries calling a binfmt I have set up for x86. On NixOS on Apple Silicon, getting x86 emulation working is a pain. Making it `inherit system` makes the build work for the Flake check.

> So unless you noticed something else that was broken, it doesn't seem to be necessary to remove the hardcoded value.

Why do we even need hardcoded values in the first place? Imo, it's better to abstract that out to `builtins.currentSystem` or whatever system-specific attribute set something is a part of.
