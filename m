From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lngen: init at unstable-2023-10-17
Date: Wed, 15 Nov 2023 17:25:04 +0000
Message-ID: <267400.rc1394525562@nixpkgs.nixlore.dev>
In-Reply-To: <267400.patch.68ce3b5fffcc@nixpkgs.nixlore.dev>
References: <267400@nixpkgs.nixlore.dev> <267400.patch.68ce3b5fffcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267400#discussion_r1394525562
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lngen/package.nix b/pkgs/by-name/ln/lngen/package.nix
> @@ -0,0 +1,24 @@
> +{ stdenv
> +, fetchFromGitHub
> +, haskellPackages
> +, lib
> +}:
> +with haskellPackages;

I would not add this at the beginning. How about using just what you need to avoid bringing the whole scope of `haskellPackages`.

E.g.: ```  libraryHaskellDepends = with haskellPackages; [ base syb parsec containers mtl ];```
