From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.envs: Drop nose dependency; modernize
Date: Mon, 29 Jul 2024 11:09:38 +0000
Message-ID: <330762.rc1695030596@nixpkgs.nixlore.dev>
In-Reply-To: <330762.patch.5dc703c75cb7@nixpkgs.nixlore.dev>
References: <330762@nixpkgs.nixlore.dev> <330762.patch.5dc703c75cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330762#discussion_r1695030596
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/envs/default.nix b/pkgs/development/python-modules/envs/default.nix
> @@ -16,44 +14,32 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
> -    nosetests --with-isolation
> +  pytestFlagsArray = [ "envs/tests.py" ];
>  
> -    runHook postCheck
> -  '';
> +  disabledTests = [ "test_list_envs" ];

Do you have any idea why this (presumably) passed under nose? I’ll try to take a look at it if I have time.
