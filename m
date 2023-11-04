From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages.iconv, v8: fix build with clang 16
Date: Sat, 04 Nov 2023 02:10:24 +0000
Message-ID: <265307.rc1382317728@nixpkgs.nixlore.dev>
In-Reply-To: <265307.patch.2c4e2d81b0a8@nixpkgs.nixlore.dev>
References: <265307@nixpkgs.nixlore.dev> <265307.patch.2c4e2d81b0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265307#discussion_r1382317728
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25465,7 +25465,19 @@ with pkgs;
> [...]
> +  v8 = callPackage ../development/libraries/v8 (
> +    let
> +      stdenv' = if stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion stdenv.cc.cc) "16"
> +        then overrideCC stdenv (llvmPackages_15.clang.override {
> +          inherit (stdenv.cc) libcxx;
> +          extraPackages = [ stdenv.cc.libcxx.cxxabi ];
> +        })
> +        else stdenv;

I'm also needing this expression in places where `llvmPackages_*.stdenv` is used, as in #264830. Can we make something like `overrideLibcxx` in #265284 a stdenv adapter before #264091 is in, so that we can simply write the following?

```suggestion
      stdenv' = if stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion stdenv.cc.cc) "16"
        then overrideLibcxx llvmPackages_15.stdenv
        else stdenv;
```
