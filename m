From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 02 Aug 2024 14:31:01 +0000
Message-ID: <328258.rc1701931242@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692024171@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692024171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1701931242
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

I think given the rest is good to go that we can leave this for now as it works, it can be improved in a future PR.
