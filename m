From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:23:26 +0000
Message-ID: <311156.rc1600037937@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600037937
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
> @@ -12,14 +12,11 @@ buildPythonPackage rec {
> [...]
> -  doCheck = false;
> -
>    propagatedBuildInputs = [ six ];
> -  nativeCheckInputs = [ nose ];
> +  nativeCheckInputs = [ pynose ];
>  
>    checkPhase = ''
>      nosetests

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pynose
  ];
  
  pythonImportsCheck = [ "blessings" ];
```
Please use `pytestCheckHook` and add `pythonImportsCheck`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
