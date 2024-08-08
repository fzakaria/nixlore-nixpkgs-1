From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: add missing C preprocessor dependency to wrapper
Date: Thu, 08 Aug 2024 15:53:09 +0000
Message-ID: <333090.rc1709816755@nixpkgs.nixlore.dev>
In-Reply-To: <333090.rc1708045222@nixpkgs.nixlore.dev>
References: <333090@nixpkgs.nixlore.dev> <333090.rc1708045222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333090#discussion_r1709816755
X-GitHub-Login: panicgh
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

There is no particular need for `finalAttrs` at this time, I just thought it looks cleaner. `finalAttrs` is now removed.
