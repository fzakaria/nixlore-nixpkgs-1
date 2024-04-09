From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_9: remove due to age
Date: Tue, 09 Apr 2024 05:07:31 +0000
Message-ID: <302750.rc1556904033@nixpkgs.nixlore.dev>
In-Reply-To: <302750.patch.b1ef46706f5f@nixpkgs.nixlore.dev>
References: <302750@nixpkgs.nixlore.dev> <302750.patch.b1ef46706f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302750#discussion_r1556904033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19272,8 +19256,8 @@ with pkgs;
>    lttv = callPackage ../development/tools/misc/lttv { };
>  
>    luaformatter = callPackage ../development/tools/luaformatter
> -    (lib.optionalAttrs (stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "9") {
> -      stdenv = overrideCC stdenv llvmPackages_9.clang;
> +    (lib.optionalAttrs (stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "12") {
> +      stdenv = overrideCC stdenv llvmPackages_12.clang;

i think this can just be removed
