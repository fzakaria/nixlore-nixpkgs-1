From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Fri, 28 Jun 2024 23:43:25 +0000
Message-ID: <323154.rc1659412996@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.039cf11847c9@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.039cf11847c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1659412996
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -130,10 +127,14 @@ buildPythonPackage rec {
>        "testQdwhWithOnRankDeficientInput5"
>      ];
>  
> -  disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +  disabledTestPaths = [
> +    # Segmentation fault

do we have an upstream issue for this?
