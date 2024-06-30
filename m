From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Sun, 30 Jun 2024 18:33:40 +0000
Message-ID: <323154.rc1660230903@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659412996@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659412996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1660230903
X-GitHub-Login: zimbatm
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

Not yet. I don't know if this is an upstream or a packaging issue.
