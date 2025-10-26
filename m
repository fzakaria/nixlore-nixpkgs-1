From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sun, 26 Oct 2025 07:29:51 +0000
Message-ID: <267296.rc2463234808@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2463234808
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -296,13 +296,59 @@ let
> [...]
> +        expected = true;
> +      };
> +      overrideAttrs-overridePythonAttrs-test-commutation = {
> +        expr =
> +          (applyOverridePythonAttrs (overrideAttrsFooBar python-package-stub))
> +          == (overrideAttrsFooBar (applyOverridePythonAttrs python-package-stub));
>          expected = true;
>        };

Suggestion for an additional test case:

```nix
chain-of-overrides =
  let
    expected = lib.genAttrs [ "a" "b" "c" "d" ] lib.id;
    result = lib.pipe python-package-stub [
      (p: p.overrideAttrs { inherit (expected) a; })
      (p: p.overridePythonAttrs { inherit (expected) b; })
      (p: p.overrideAttrs { inherit (expected) c; })
      (p: p.overridePythonAttrs { inherit (expected) d; })
      (builtins.intersectAttrs expected)
    ];
  in
  {
    expr = expected == result;
    expected = true;
  };
```
