From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydrogram: don't use async in tests
Date: Sun, 11 May 2025 03:38:50 +0000
Message-ID: <406033.rc2083387214@nixpkgs.nixlore.dev>
In-Reply-To: <406033.rc2083384170@nixpkgs.nixlore.dev>
References: <406033@nixpkgs.nixlore.dev> <406033.rc2083384170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406033#discussion_r2083387214
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrogram/default.nix b/pkgs/development/python-modules/hydrogram/default.nix
> @@ -25,6 +25,11 @@ buildPythonPackage rec {
>      hash = "sha256-QpweUDCypTxOOWL08gCUuMgbuE4130iNyxRpUNuSBac=";
>    };
>  
> +  patches = [
> +    # adapted from https://github.com/hydrogram/hydrogram/commit/7431319a1d990aa838012bd566a9746da7df2a6e
> +    ./fix-async-in-test.patch

Didn't know `fetchpatch2` had `excludes`. Thanks!
