From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 14:35:15 +0000
Message-ID: <331173.rc1698628044@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1698605896@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1698605896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1698628044
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter0_21/default.nix b/pkgs/development/python-modules/tree-sitter0_21/default.nix
> @@ -30,6 +31,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "tree_sitter" ];
>  
> +  # Needed explicitly for Python >= 3.12 as tree-sitter provides
> +  # calls to distutils functions to compile language files
> +  propagatedBuildInputs = [ distutils ];
> +

distutils is required for tree-sitter 0.21 to work. It was removed from the core library in Python 3.12, so it's not really an optional dependency here.
