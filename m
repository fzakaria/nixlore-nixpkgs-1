From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages.iconv, v8: fix build with clang 16
Date: Sat, 04 Nov 2023 02:51:46 +0000
Message-ID: <265307.rc1382322500@nixpkgs.nixlore.dev>
In-Reply-To: <265307.rc1382317728@nixpkgs.nixlore.dev>
References: <265307@nixpkgs.nixlore.dev> <265307.rc1382317728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265307#discussion_r1382322500
X-GitHub-Login: reckenrode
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

There is one caveat. The libc++ 16 headers can’t be parsed by clang 14 or older. I’ll base the adapter’s implementation on #264091, so it can be used when a package needs an older version of clang to build. It can be deprecated once that PR is merged.
