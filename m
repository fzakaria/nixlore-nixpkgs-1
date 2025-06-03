From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 16:37:50 +0000
Message-ID: <406740.rc2124397630@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124397630
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +      );
> +    in
> +    [
> +      {
> +        message = "`${columnName}' doesn't match the index `${indexName}': ${errors}";
> +        assertion = !leftCond && !rightCond;
> +      }
> +    ];

```suggestion
    let
      sd = symmDiff index column;
      indexIsSubsetOfColumn = sd.onlyLeft == { };
      columnIsSubsetOfIndex = sd.onlyRight == { };
      left = "is missing rows ${lib.concatStringsSep ", " (lib.attrNames sd.onlyLeft)}";
      right = "defines undeclared rows ${lib.concatStringsSep ", " (lib.attrNames sd.onlyRight)}";
      errors = lib.concatStringsSep ", and" (
        lib.optionals (!indexIsSubsetOfColumn) [ left ] ++ lib.optionals (!columnIsSubsetOfIndex) [ right ]
      );
    in
    [
      {
        message = "`${columnName}' doesn't match the index `${indexName}': ${errors}";
        assertion = indexIsSubsetOfColumn && columnIsSubsetOfIndex;
      }
    ];
```
