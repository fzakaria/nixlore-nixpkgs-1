From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Wed, 21 May 2025 23:16:07 +0000
Message-ID: <408480.rc2101341373@nixpkgs.nixlore.dev>
In-Reply-To: <408480.rc2094616492@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev> <408480.rc2094616492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#discussion_r2101341373
X-GitHub-Login: zhaofengli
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

Came back to this and went through the backtrace - Turns out it was caused by the fallback SDK conditional added in #346043. I opened #409574 to fix this.
