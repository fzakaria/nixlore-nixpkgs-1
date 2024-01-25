From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Thu, 25 Jan 2024 13:14:08 +0000
Message-ID: <282727.rc1466363367@nixpkgs.nixlore.dev>
In-Reply-To: <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1466363367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -54,6 +54,14 @@ stdenv.mkDerivation rec {
>        hash = "sha256-LNoPg1KCoP8RWxU/AzHR52f4Dww24I9BGQJedMhFxyQ=";
>        relative = "libcxx";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

Any reason not to apply this unconditionally?  That way people are more likely to notice if some change breaks it.
