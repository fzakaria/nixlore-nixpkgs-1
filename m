From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sun, 21 Jan 2024 10:58:39 +0000
Message-ID: <282221.rc1460809388@nixpkgs.nixlore.dev>
In-Reply-To: <282221.patch.1bb69e8dfd52@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev> <282221.patch.1bb69e8dfd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221#discussion_r1460809388
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11752,7 +11752,7 @@ with pkgs;
>      boost = boost179;
>      libclang = llvmPackages_15.libclang;
>      clang =
> -      if stdenv.cc.libcxx != null
> +      if stdenv.cc.isClang

`stdenv.cc.libcxx.pname` should be checked. Not all `clang` based `stdenv`s use libcxx which would be the case in the `else` condition then…
