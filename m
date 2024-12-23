From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basedmypy: init at 2.8.1
Date: Mon, 23 Dec 2024 02:59:13 +0000
Message-ID: <364818.rc1895186254@nixpkgs.nixlore.dev>
In-Reply-To: <364818.patch.11bed26c582b@nixpkgs.nixlore.dev>
References: <364818@nixpkgs.nixlore.dev> <364818.patch.11bed26c582b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364818#discussion_r1895186254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basedmypy/default.nix b/pkgs/development/python-modules/basedmypy/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    pytestCheckHook
> +    setuptools
> +    tomli
> +  ] ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  disabledTests =
> +    [ ]
> +    ++ lib.optionals (pythonAtLeast "3.12") [

```suggestion
  disabledTests = lib.optionals (pythonAtLeast "3.12") [
```
