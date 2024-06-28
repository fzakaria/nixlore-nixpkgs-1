From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Fri, 28 Jun 2024 12:01:42 +0000
Message-ID: <316901.rc1658642483@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1655361631@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1655361631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1658642483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15402,6 +15404,20 @@ self: super: with self; {
>  
>    tree-sitter = callPackage ../development/python-modules/tree-sitter { };
>  
> +  tree-sitter0_21 = callPackage ../development/python-modules/tree-sitter0_21 { };

> I guess you should at least make yourself the maintainer rather then fabaff. I also don't know how to feel about keeping the older version alive, I guess it's fine as long as their is still upstream support, but once upstream drops support we kinda wann drop it as well I think.

You are correct, this is not ideal, but this is related to the choice of `python3.pkgs.tree-sitter-languages` v.s `python3.pkgs.tree-sitter-make`. The later is not packaged in Nixpkgs yet, and [for a good reason](https://github.com/Freed-Wu/autotools-language-server/commit/f149843becfcfd6b2bb4a98eb1f3984c01d5fd33#r142659163) and the former has [this issue](https://github.com/grantjenks/py-tree-sitter-languages/issues/67) with the latest version of `python3.pkgs.tree-sitter`.

TBH only now I managed to explain it good enough :) The situation perhaps should have been explained in some comments.
