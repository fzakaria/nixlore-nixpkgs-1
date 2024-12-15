From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Sun, 15 Dec 2024 22:07:56 +0000
Message-ID: <365443.rc1885900109@nixpkgs.nixlore.dev>
In-Reply-To: <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1885900109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-mailcap/default.nix b/pkgs/development/python-modules/standard-mailcap/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "standard_mailcap";
> +  version = "3.13.0";
> +  disabled = pythonOlder "3.13";
> +  src = fetchPypi {

```suggestion
  version = "3.13.0";
  pyproject = true;

  disabled = pythonOlder "3.13";

  src = fetchPypi {
```
