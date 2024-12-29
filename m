From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Sun, 29 Dec 2024 09:33:29 +0000
Message-ID: <365343.rc1899095749@nixpkgs.nixlore.dev>
In-Reply-To: <365343.patch.1186e7e8ddbc@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev> <365343.patch.1186e7e8ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#discussion_r1899095749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -1,41 +1,56 @@
> [...]
> +  postPatch =
> +    lib.optionalString (pythonOlder "3.12") ''
> +      substituteInPlace picos/modeling/problem.py \
> +        --replace-fail "mappingproxy(OrderedDict({'x': <3×1 Real Variable: x>}))" "mappingproxy(OrderedDict([('x', <3×1 Real Variable: x>)]))"
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
> +      rm tests/ptest_quantentr.py # TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'
> +    '';

```suggestion
    ''
    # TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'
    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
      rm tests/ptest_quantentr.py
    '';
```
We always try to keep comments out of the scripts to be able to rephrase/remove them without causing useless rebuilds.
