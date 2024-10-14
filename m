From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: use cython 0.29.37 to fix compile error
Date: Mon, 14 Oct 2024 11:02:59 +0000
Message-ID: <348147.rc1799274809@nixpkgs.nixlore.dev>
In-Reply-To: <348147.rc1798964889@nixpkgs.nixlore.dev>
References: <348147@nixpkgs.nixlore.dev> <348147.rc1798964889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348147#discussion_r1799274809
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14606,7 +14606,16 @@ self: super: with self; {
>      libsoxr = pkgs.soxr;
>    };
>  
> -  spacy = callPackage ../development/python-modules/spacy { };
> +  spacy = callPackage ../development/python-modules/spacy {
> +    cython_0 = cython_0.overridePythonAttrs (old: rec {

Sure, thanks for the suggestion.
