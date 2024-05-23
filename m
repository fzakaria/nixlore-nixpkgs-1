From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoinMP: backport build fixes for musl-libc
Date: Thu, 23 May 2024 07:18:51 +0000
Message-ID: <313603.rc1611133616@nixpkgs.nixlore.dev>
In-Reply-To: <313603.rc1610224506@nixpkgs.nixlore.dev>
References: <313603@nixpkgs.nixlore.dev> <313603.rc1610224506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313603#discussion_r1611133616
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/CoinMP/default.nix b/pkgs/development/libraries/CoinMP/default.nix
> @@ -9,6 +9,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # backport build fixes for pkgsMusl.CoinMP
> +    # https://github.com/coin-or/Clp/commit/b637e1d633425ae21ec041bf7f9e06f56b741de0
> +    ./0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
> +    # https://github.com/coin-or/Clp/commit/e749fe6b11a90006d744af2ca2691220862e3a59
> +    ./0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
> +    # https://github.com/coin-or/Cgl/commit/57d8c71cd50dc27a89eaeb4672499bca55f1fd72

Removed the comment and moved the fetchpatched patch to the top of the list (otherwise it gets confusing)
