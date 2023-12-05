From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Tue, 05 Dec 2023 11:23:07 +0000
Message-ID: <271597.rc1415398661@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.7ba7e2dd65fe@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.7ba7e2dd65fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1415398661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -30,15 +30,15 @@ buildPythonPackage rec {
> [...]
>      certifi
>      charset-normalizer
>      idna
>      urllib3
>    ];
>  
> -  passthru.optional-dependencies = {
> +  optional-dependencies = {

This makes sense but I think we are hiding now that a change to anything in that list is not triggering a rebuild of the package which is unexpected.
