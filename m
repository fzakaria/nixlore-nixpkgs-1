From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply: rav1e: remove build-time dependency on libgit2
Date: Tue, 03 Dec 2024 07:15:57 +0000
Message-ID: <360999.rc1867165089@nixpkgs.nixlore.dev>
In-Reply-To: <360999.rc1866698612@nixpkgs.nixlore.dev>
References: <360999@nixpkgs.nixlore.dev> <360999.rc1866698612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360999#discussion_r1867165089
X-GitHub-Login: paparodeo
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

so the `substituteInPlace` was chosen over `buildFeatures` as that will not cause issues if the underlying `buildFeatures` change.
