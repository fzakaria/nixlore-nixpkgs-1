From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 21:13:16 +0000
Message-ID: <360151.rc1956722253@nixpkgs.nixlore.dev>
In-Reply-To: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1956722253
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
> @@ -29,9 +29,15 @@ rec {
> [...]
> +      with pkgs.stdenv.hostPlatform;
> +      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";
> +    includeSystemImages =
> +      with pkgs.stdenv.hostPlatform;
> +      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";
> +    includeNDK =
> +      with pkgs.stdenv.hostPlatform;
> +      system == "x86_64-linux" || system == "x86_64-darwin" || system == "aarch64-darwin";

Maybe we should pass an "if-supported" string here. Then if it's "if-supported" we can just not include it instead of erroring.
