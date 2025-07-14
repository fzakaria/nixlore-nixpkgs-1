From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Mon, 14 Jul 2025 09:06:39 +0000
Message-ID: <424180.rc2204303562@nixpkgs.nixlore.dev>
In-Reply-To: <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev> <424180.patch.1288f57e5579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#discussion_r2204303562
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -193,42 +192,19 @@ To add an Agda package to `nixpkgs`, the derivation should be written to `pkgs/d
> [...]
>  When writing an Agda package it is essential to make sure that no `.agda-lib` file gets added to the store as a single file (for example by using `writeText`). This causes Agda to think that the nix store is a Agda library and it will attempt to write to it whenever it typechecks something. See [https://github.com/agda/agda/issues/4613](https://github.com/agda/agda/issues/4613).
>  
>  In the pull request adding this library,
>  you can test whether it builds correctly by writing in a comment:
>  
>  ```
> -@ofborg build agdaPackages.iowa-stdlib
> +@ofborg build agdaPackages.library-name

Nit: is there some way to make it clear that `library-name` should be substituted for the actual package name. (Maybe this is really obvious and I'm nitpicking over nothing)
