From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 23 Feb 2025 07:54:02 +0000
Message-ID: <379534.rc1966699376@nixpkgs.nixlore.dev>
In-Reply-To: <379534.patch.6b6a23b33843@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev> <379534.patch.6b6a23b33843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#discussion_r1966699376
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -58,15 +58,20 @@ let
> [...]
>  in
> -stdenv.mkDerivation ({
> +stdenv.mkDerivation (finalAttrs: {
>    inherit buildInputs;
>    pname = "android-sdk-${lib.concatMapStringsSep "-" (package: package.name) sortedPackages}";
>    version = lib.concatMapStringsSep "-" (package: package.revision) sortedPackages;
> -  src = map (package: package.archives) packages;
> +  src = lib.flatten (map (package: package.archives) packages);

This was ending up like `src = [ [] ]`
