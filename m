From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Package.sure: drop nose dependency
Date: Sat, 27 Jul 2024 00:46:28 +0000
Message-ID: <330012.rc1693711328@nixpkgs.nixlore.dev>
In-Reply-To: <330012.patch.3b6f64bb88bd@nixpkgs.nixlore.dev>
References: <330012@nixpkgs.nixlore.dev> <330012.patch.3b6f64bb88bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330012#discussion_r1693711328
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sure/default.nix b/pkgs/development/python-modules/sure/default.nix
> @@ -23,17 +23,20 @@ buildPythonPackage rec {
> [...]
>    ];
> -
> -  doCheck = pythonOlder "3.12"; # nose requires imp module
> -
> -  nativeCheckInputs = [ nose ];
> +  preCheck = ''
> +    rm tests/test_old_api.py # require nose
> +  '';

Can you use `disabledTests`/`disabledTestPaths` here? (Nit: Please add a newline before the definition, as well.)
