From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 26 Mar 2025 23:21:45 +0000
Message-ID: <377785.rc2015123177@nixpkgs.nixlore.dev>
In-Reply-To: <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev> <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#discussion_r2015123177
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -88,7 +88,7 @@ buildPythonPackage {
>  
>    pythonImportsCheck = [ "torchvision" ];
>    checkPhase = ''
> -    HOME=$TMPDIR py.test test --ignore=test/test_datasets_download.py
> +    HOME=$(mktemp -d) py.test test --ignore=test/test_datasets_download.py
>    '';
>  
>    nativeCheckInputs = [ pytest ];

```suggestion
    py.test test --ignore=test/test_datasets_download.py
  '';

  nativeCheckInputs = [
    pytest
    writableTmpDirAsHomeHook
  ];
```
