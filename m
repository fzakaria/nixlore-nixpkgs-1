From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.reflex: 0.7.4a0 -> 0.7.5
Date: Mon, 24 Mar 2025 22:39:55 +0000
Message-ID: <392890.rc2011019893@nixpkgs.nixlore.dev>
In-Reply-To: <392890.patch.9d248114fa1d@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev> <392890.patch.9d248114fa1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890#discussion_r2011019893
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
> @@ -17,24 +19,27 @@ buildPythonPackage rec {
> [...]
> -  # pythonImportsCheck = [ "reflex_chakra" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # there are no "test_*.py" files, and the
> +  # other files with `test_*` functions are not maintained it seems
>    doCheck = false;
>  
>    meta = with lib; {

```suggestion
  meta = {
```
If you feel like it.
