From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.symspellpy: fix tests for python 3.12
Date: Thu, 21 Mar 2024 13:26:29 +0000
Message-ID: <297713.rc1533905470@nixpkgs.nixlore.dev>
In-Reply-To: <297713.patch.bd2513afae72@nixpkgs.nixlore.dev>
References: <297713@nixpkgs.nixlore.dev> <297713.patch.bd2513afae72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297713#discussion_r1533905470
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
> @@ -31,6 +32,13 @@ buildPythonPackage rec {
>        url = "https://patch-diff.githubusercontent.com/raw/mammothb/symspellpy/pull/150.patch";
>        hash = "sha256-mdUJMrcPv5zczIRP+8u5vicz2IE1AUN3YP0+zg3jqZg=";
>      })
> +  ] ++ lib.optionals (pythonAtLeast "3.12") [

If the patch is safe to apply to python3.11 and below, please do it for maintainability.
