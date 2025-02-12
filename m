From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tree-sitter: enable tests
Date: Wed, 12 Feb 2025 13:52:31 +0000
Message-ID: <377525.rc1952687921@nixpkgs.nixlore.dev>
In-Reply-To: <377525.patch.c31e83ecd21c@nixpkgs.nixlore.dev>
References: <377525@nixpkgs.nixlore.dev> <377525.patch.c31e83ecd21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377525#discussion_r1952687921
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -28,6 +28,11 @@ buildPythonPackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  # see https://github.com/tree-sitter/py-tree-sitter/issues/330#issuecomment-2629403946
> +  patches = lib.optional (
> +    stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux
> +  ) ./segfault-patch.diff;

```suggestion
  patches = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
    ./segfault-patch.diff
  ];
```
`lib.optionals` is preferred.
