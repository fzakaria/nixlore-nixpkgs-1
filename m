From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Thu, 20 Jun 2024 15:39:56 +0000
Message-ID: <320783.rc1647784767@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1647784767
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15486,6 +15486,13 @@ self: super: with self; {
>  
>    tree-sitter0_21 = callPackage ../development/python-modules/tree-sitter0_21 { };
>  
> +  tree-sitter-grammars = lib.recurseIntoAttrs (lib.mapAttrs
> +    (name: grammarDrv: callPackage ../development/python-modules/tree-sitter-grammars { inherit name grammarDrv; })
> +    (lib.attrsets.removeAttrs pkgs.tree-sitter.builtGrammars [
> +      # ImportError: /nix/store/7w7piy6hpdj1swdg5r0bz47gk2g3q855-tree-sitter-perl-grammar-0.22.5/parser: undefined symbol: isnumber
> +      "tree-sitter-perl"

May be blocked by https://github.com/ganezdragon/tree-sitter-perl/issues/45.
