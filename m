From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Thu, 01 Aug 2024 03:31:30 +0000
Message-ID: <331173.rc1699353103@nixpkgs.nixlore.dev>
In-Reply-To: <331173.patch.f97a1c5460c3@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.patch.f97a1c5460c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1699353103
X-GitHub-Login: natsukium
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

Please don't propagate `distutils`. It should go to `build-system` instead.
