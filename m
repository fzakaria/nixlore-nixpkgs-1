From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Thu, 01 Aug 2024 15:25:29 +0000
Message-ID: <331173.rc1700391436@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1699353103@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1699353103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1700391436
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter0_21/default.nix b/pkgs/development/python-modules/tree-sitter0_21/default.nix
> @@ -30,6 +30,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "tree_sitter" ];
>  
> +  # Needed explicitly for Python >= 3.12 as tree-sitter provides
> +  # calls to distutils functions to compile language files
> +  dependencies = lib.optionals (pythonAtLeast "3.12") [ distutils ];

distutils was still included in the base library up through 3.11. It has been deprecated since forever, but it wasn't removed from the stdlib until 3.12. Since this library uses distutils internally (up through version 0.21) with direct calls, it's needed to bring it forward with this version of tree-sitter.
