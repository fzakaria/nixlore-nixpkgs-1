From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 19:50:07 +0000
Message-ID: <328258.rc1692038522@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692024171@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692024171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692038522
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
> @@ -48,16 +52,19 @@ buildPythonPackage rec {
> [...]
> +    pycountry
> +    pyairports
>    ];
>  
> -  pythonImportsCheck = [ "outlines" ];
> +  checkPhase = ''
> +    export HOME=$(mktemp -d)
> +    python3 -c 'import outlines'

I tried that first and it did not work, I don't think `preCheck` applies to the import check.
