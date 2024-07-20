From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: work around build failure with Rust 1.79
Date: Sat, 20 Jul 2024 07:42:10 +0000
Message-ID: <328601.rc1685301727@nixpkgs.nixlore.dev>
In-Reply-To: <328601.patch.5e496546441d@nixpkgs.nixlore.dev>
References: <328601@nixpkgs.nixlore.dev> <328601.patch.5e496546441d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328601#discussion_r1685301727
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
> @@ -45,6 +45,8 @@ rustPlatform.buildRustPackage rec {
>    # and linking it with cctools ld64.
>    postPatch = lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
>      substituteInPlace build.rs --replace-fail '.arg("-x")' '.arg("-S")'
> +    # Thin LTO doesn’t appear to work with Rust 1.79. rav1e fail to build when building fern.
> +    substituteInPlace Cargo.toml --replace-fail 'lto = "thin"' 'lto = "fat"'

this seems ok to me just by looking at the commit that added `thin` https://github.com/xiph/rav1e/commit/9f6645a4427a13478250753f8986d6753854cf67 and the fact this is darwin x64 only.
