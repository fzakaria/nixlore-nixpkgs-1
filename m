From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.langchain-standard-tests: init at 0.1.1; refactor langchain-related libraries
Date: Wed, 21 Aug 2024 12:31:42 +0000
Message-ID: <336215.rc1724971144@nixpkgs.nixlore.dev>
In-Reply-To: <336215.patch.3a2eb18d79af@nixpkgs.nixlore.dev>
References: <336215@nixpkgs.nixlore.dev> <336215.patch.3a2eb18d79af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336215#discussion_r1724971144
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -76,6 +69,12 @@ buildPythonPackage rec {
> [...]
>    pytestFlagsArray = [ "tests/unit_tests" ];
>  
> +  # don't add langchain-standard-tests to nativeCheckInputs
> +  # to avoid circular import
> +  preCheck = ''
> +    export PYTHONPATH=${src}/libs/standard-tests:$PYTHONPATH
> +  '';
> +

Nice trick ! I did that in the PR I merged yesterday because I wanted to make a package out of `langchain-standard-tests` but I failed and left it as it was. This is a cool improvement!
