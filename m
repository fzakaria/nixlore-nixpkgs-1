From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Mon, 24 Feb 2025 22:32:04 +0000
Message-ID: <384588.rc1968509449@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1966861937@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1966861937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1968509449
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,7 +43,7 @@ let
>    );
>  
>    forceRust = features.rust or false;
> -  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +  kernelSupportsRust = lib.versionAtLeast version "6.7" && !stdenv.hostPlatform.isi686;

I saw this location, but - other than the "known to be broken" quirk - it seemed to be reserved for conditions related to the `rustc` toolchain itself. The condition that we want to introduce here may change depending on the version number in the future (in the scheme of `(lib.versionAtLeast version "6.7" && !stdenv.hostPlatform.isi686) || lib.versionAtLeast version "6.15"` or something similar, all depends on how the selection of Rust-enabled platforms evolves).

That said, I don't have a horse in this race, so if you want to have the condition in `generic.nix` despite that then I'm happy to follow, just let me know.
