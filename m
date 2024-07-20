From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustle: use gettext from nixpkgs
Date: Sat, 20 Jul 2024 13:20:19 +0000
Message-ID: <328588.rc1685433430@nixpkgs.nixlore.dev>
In-Reply-To: <328588.rc1685273902@nixpkgs.nixlore.dev>
References: <328588@nixpkgs.nixlore.dev> <328588.rc1685273902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328588#discussion_r1685433430
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
> @@ -32,6 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-r29Z+6P+yuCpOBUE3vkESd15lcGXs5+ZTBiQ9nW6DJ4=";
>    };
>  
> +  # Use gettext from nixpkgs instead of the vendored one, which does not build on Darwin with clang 16.
> +  env = {
> +    GETTEXT_BIN_DIR = lib.getBin buildPackages.gettext;
> +    GETTEXT_INCLUDE_DIR = lib.getDev gettext;
> +    GETTEXT_LIB_DIR = lib.getLib gettext;

I updated the PR to make it conditional on Darwin and specify the correct paths. Since the `gettext-system` feature is enabled in upstream’s `Cargo.lock`, I revised the comment and dropped setting the `GETTEXT_SYSTEM` variable.
