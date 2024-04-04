From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asn1crypto: use `let .. in` instead of top-level `with`
Date: Thu, 04 Apr 2024 05:53:10 +0000
Message-ID: <300734.rc1550965259@nixpkgs.nixlore.dev>
In-Reply-To: <300734.patch.c42e9be69246@nixpkgs.nixlore.dev>
References: <300734@nixpkgs.nixlore.dev> <300734.patch.c42e9be69246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300734#discussion_r1550965259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1crypto/default.nix b/pkgs/development/python-modules/asn1crypto/default.nix
> @@ -13,28 +13,28 @@
> [...]
>      rev = "b763a757bb2bef2ab63620611ddd8006d5e9e4a2";
>      hash = "sha256-11WajEDtisiJsKQjZMSd5sDog3DuuBzf1PcgSY+uuXY=";
> -  }
> -);
> +  };
> +in
>  
>  buildPythonPackage rec {

Seems like `rec` is not needed here.

(It is still needed in `provenance = ...` above, so ignore my earlier comment, which I deleted already)
