From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Wed, 21 Aug 2024 08:34:28 +0000
Message-ID: <334269.rc1724661519@nixpkgs.nixlore.dev>
In-Reply-To: <334269.rc1724617111@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.rc1724617111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1724661519
X-GitHub-Login: lf-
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

Nope, disabling fortify does not seem to stop LTO from exploding spectacularly in a conflagration of linker errors. I've still turned it off alongside a corrected LTO check as you suggest and pushed the result though.
