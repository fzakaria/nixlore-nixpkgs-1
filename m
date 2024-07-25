From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 19:35:12 +0000
Message-ID: <328258.rc1692024171@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.a96e5f0ae06f@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.a96e5f0ae06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692024171
X-GitHub-Login: SomeoneSerge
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

This is `pythonImportsCheck` with `preCheck = ''export HOME=..''`
