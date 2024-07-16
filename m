From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pastescript: remove nose dependency
Date: Tue, 16 Jul 2024 01:33:35 +0000
Message-ID: <327246.rc1678640381@nixpkgs.nixlore.dev>
In-Reply-To: <327246.rc1677559731@nixpkgs.nixlore.dev>
References: <327246@nixpkgs.nixlore.dev> <327246.rc1677559731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327246#discussion_r1678640381
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastescript/default.nix b/pkgs/development/python-modules/pastescript/default.nix
> @@ -33,10 +34,7 @@ buildPythonPackage rec {
>    # test suite seems to unset PYTHONPATH
>    doCheck = false;
>  
> -  nativeCheckInputs = [
> -    nose
> -    pytestCheckHook
> -  ];
> +  nativeCheckInputs = [ pytestCheckHook ];

pastedeploy does something similar but its tests pass. Probably the use of the deprecated `pkg_resources` is causing the issue? Anyways, it's not something we should try to fix.
