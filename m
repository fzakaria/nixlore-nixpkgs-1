From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 18:11:16 +0000
Message-ID: <384838.rc1970302259@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1970069816@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1970069816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1970302259
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -25,12 +31,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-t44Q4yBdcYAk6jkRrzAHXBsJTsRTHAD95Wyxd3waaHc=";
>  
> +  patches = [
> +    ./patches/unvendor-sqlite.patch
> +    ./patches/tests-no-chown.patch
> +    ./patches/tests-replace-hardcoded-paths.patch
> +    ./patches/tests-darwin-differences.patch

I'm not sure I follow, do you suggest moving the patch files out of the subdirectory?
