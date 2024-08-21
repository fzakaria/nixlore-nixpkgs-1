From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Wed, 21 Aug 2024 08:06:23 +0000
Message-ID: <334269.rc1724617111@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1724617111
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -184,13 +180,20 @@ stdenv.mkDerivation {
> [...]
> +  mesonBuildType = "debugoptimized";
> +
>    mesonFlags =
>      [
> -      # LTO optimization
> +      # Enable LTO, since it improves eval performance a fair amount
> +      # LTO is disabled on static due to strange linking errors related to some printf function getting excessively inlined or something?
> +      (lib.mesonBool "b_lto" (!enableStatic))

this is not entirely correct. aarch64-unknown-linux-gnu -> aarch64-unknown-linux-musl (non-static) also fails with the same errors, so it's musl not static.
Instead, you could add hardeningDisable = "fortify"; for musl, because this error is actually from the fortify-headers hardening.
