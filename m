From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Sun, 18 May 2025 20:25:21 +0000
Message-ID: <408480.rc2094618375@nixpkgs.nixlore.dev>
In-Reply-To: <408480.rc2094616492@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.rc2094616492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2094618375
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenv,
> +}:
> +
> +self: super: let
> +  # Tricky: fetchSDK cannot be called with boot fetchurl
> +  isBoot = stdenv.name != "bootstrap-stage0-stdenv-darwin";

That’s surprising because the Darwin stdenv bootstrap doesn’t use `fetchurl/boot.nix`. Does `--show-trace` have anything useful?
