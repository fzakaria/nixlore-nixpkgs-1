From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Thu, 01 Aug 2024 03:42:02 +0000
Message-ID: <331173.rc1699358253@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1699353103@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1699353103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1699358253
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

Without distutils being propagated to downstream libraries, tree-sitter 0.21 does not work on Python 3.12. It isn't part of this package's build system, but rather part of the library's internal calls that other libraries using this one depend on. Removing it from dependencies and putting it in build-system would be incorrect and render this package non-functional again.
