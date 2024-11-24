From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Sun, 24 Nov 2024 09:30:59 +0000
Message-ID: <357687.rc1855404824@nixpkgs.nixlore.dev>
In-Reply-To: <357687.rc1853628572@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.rc1853628572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1855404824
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:

I have no clue whether that is a robust way of benchmarking. But a) I would use just nix eval and b) I would be afraid of this running into eval caching.
