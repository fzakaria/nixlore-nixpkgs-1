From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mecab-nodic,mecab,python3Package.uamqp,source-highlight: fix build with clang 16
Date: Sat, 04 Nov 2023 12:26:46 +0000
Message-ID: <265344.rc1382382999@nixpkgs.nixlore.dev>
In-Reply-To: <265344.rc1382368815@nixpkgs.nixlore.dev>
References: <265344@nixpkgs.nixlore.dev> <265344.rc1382368815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265344#discussion_r1382382999
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mecab/default.nix b/pkgs/tools/text/mecab/default.nix
> @@ -6,6 +6,10 @@ in
>  stdenv.mkDerivation (finalAttrs: ((mecab-base finalAttrs) // {
>    pname = "mecab";
>  
> +  # mecab uses several features that have been removed in C++17.
> +  # Force the language mode to C++14, so that it can compile with clang 16.
> +  makeFlags = [ "CXXFLAGS=-std=c++14" ];
> +

I’ve moved `makeFlags` to `base.nix` and pushed an updated PR.
