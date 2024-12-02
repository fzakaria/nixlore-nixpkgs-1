From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply: rav1e: remove build-time dependency on libgit2
Date: Mon, 02 Dec 2024 22:18:30 +0000
Message-ID: <360999.rc1866698612@nixpkgs.nixlore.dev>
In-Reply-To: <360999.patch.fab8f4325c05@nixpkgs.nixlore.dev>
References: <360999@nixpkgs.nixlore.dev> <360999.patch.fab8f4325c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360999#discussion_r1866698612
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
> @@ -23,30 +20,26 @@ rustPlatform.buildRustPackage rec {
> [...]
>      nasm
>    ];
>  
> -  env.LIBGIT2_NO_VENDOR = 1;
> +  postPatch =
> +    ''
> +      # remove feature that requires libgit2 and is only used to print a version string
> +      substituteInPlace Cargo.toml --replace-fail '"git_version",' ""

This is from the previous patch so I'm not going to block on it, but I think it would be nice to properly disable this through Cargo

```nix
buildNotDefaultFeatures = true;
buildFeatures = [ "asm" "binaries" "signal_support" "threading" ];
```
