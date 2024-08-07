From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: add missing C preprocessor dependency to wrapper
Date: Wed, 07 Aug 2024 22:44:14 +0000
Message-ID: <333090.rc1708045222@nixpkgs.nixlore.dev>
In-Reply-To: <333090.patch.1817b508705e@nixpkgs.nixlore.dev>
References: <333090@nixpkgs.nixlore.dev> <333090.patch.1817b508705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333090#discussion_r1708045222
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -1,26 +1,35 @@
> [...]
> +let
>    gradle = gradle_7;
> -
>  in
> -stdenv.mkDerivation {
> -  inherit pname version;
> +
> +stdenv.mkDerivation (finalAttrs: {

What is the actual benefit of `finalAttrs` here? You cannot override `version`, because this would require changing the `hash`. So it can be used only for changing `pname`. It might be useful to rename the package, but IMHO not much. Or am I missing something?
