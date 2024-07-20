From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustle: use gettext from nixpkgs
Date: Sat, 20 Jul 2024 06:12:54 +0000
Message-ID: <328588.rc1685272770@nixpkgs.nixlore.dev>
In-Reply-To: <328588.patch.58b9659b655c@nixpkgs.nixlore.dev>
References: <328588@nixpkgs.nixlore.dev> <328588.patch.58b9659b655c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328588#discussion_r1685272770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
> @@ -32,6 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # Use gettext from nixpkgs instead of the vendored one, which does not build on Darwin with clang 16.
> +  env = {
> +    GETTEXT_BIN_DIR = lib.getBin buildPackages.gettext;
> +    GETTEXT_INCLUDE_DIR = lib.getDev gettext;
> +    GETTEXT_LIB_DIR = lib.getLib gettext;
> +    GETTEXT_SYSTEM = true;

These should be only needed on Darwin?

https://gitlab.gnome.org/World/bustle/-/blob/816488be5d81890e167b844460078a463b18eb84/Cargo.toml#L13
https://github.com/gettext-rs/gettext-rs/blob/master/gettext-sys/build.rs#L88-L91
