From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Sun, 21 Jul 2024 13:43:20 +0000
Message-ID: <308854.rc1685743031@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1685743031
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  appimageTools,
> +}:
> +let
> +  pname = "creality-print";
> +  version = if stdenv.isLinux then "4.3.7.6627" else "5.1.1.9490";
> +  versionChangelog = lib.concatStringsSep "." (lib.take 3 (lib.splitString "." version));
> +
> +  src = fetchurl {

Rather than the confusing-to-read and less-maintainable chain of if-statements, why not move the invidual `src` values into the respective linux and darwin derivations? I imagine that'd be friendlier to existing update scripts as well.
