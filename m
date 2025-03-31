From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Mon, 31 Mar 2025 02:59:21 +0000
Message-ID: <394651.rc2020360894@nixpkgs.nixlore.dev>
In-Reply-To: <394651.rc2020204821@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.rc2020204821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020360894
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -4,30 +4,33 @@
> [...]
>    setuptools,
> -  tree-sitter-languages,
> +  tree-sitter-language-pack,
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  version = "0.8.1";

I saw in the [best practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) that using `rec` is considered an anti-pattern and should generally be avoided.

However, after revisiting #315337, I realized that all three approaches were considered acceptable. So, I think it might be reasonable to keep using rec for now and wait for the treewide migration to avoid unnecessary discussions around style preferences. For new packages, I personally prefer the `let ... in` pattern.
