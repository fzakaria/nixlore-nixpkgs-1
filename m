From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetryPlugins.poeblix: renamed from poetryPlugins.poetry-plugin-poeblix
Date: Sun, 31 Mar 2024 13:47:57 +0000
Message-ID: <300432.rc1545676214@nixpkgs.nixlore.dev>
In-Reply-To: <300432.rc1545597148@nixpkgs.nixlore.dev>
References: <300432@nixpkgs.nixlore.dev> <300432.rc1545597148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300432#discussion_r1545676214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
> @@ -16,20 +17,22 @@ buildPythonPackage rec {
> [...]
> -  doCheck = false;
> +  buildInputs = [
> +    poetry
> +  ];
> +
>    pythonImportsCheck = ["poeblix"];
>  
> +  # Needs a working poetry with this plugin already installed

> they depend on having installed the plugin in poetry beforehand

There is no difference between that and having both poetry and poeblix in $PYTHONPATH.

> Apart from that, currently one of the tests, https://github.com/spoorn/poeblix/blob/main/test/test_walkthrough.py#L10 , fails with python 3.11 (in upstream, not related to nixpkgs).

Please open an upstream issue about that and quote it as the reason for disabling tests instead.
