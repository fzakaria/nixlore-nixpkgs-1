From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Thu, 07 Dec 2023 00:19:17 +0000
Message-ID: <271597.rc1418150936@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415398661@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415398661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1418150936
X-GitHub-Login: adisbladis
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

Yes, the rebuild-less nature is a bit obfuscated. I don't know what to do about that apart from maybe documenting it more clearly.
