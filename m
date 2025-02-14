From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.textual: skip failing tests on darwin
Date: Fri, 14 Feb 2025 00:51:57 +0000
Message-ID: <381825.rc1955405592@nixpkgs.nixlore.dev>
In-Reply-To: <381825.patch.8b23d3eb8449@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev> <381825.patch.8b23d3eb8449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825#discussion_r1955405592
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -61,10 +59,15 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  disabledTestPaths =
> +    [
> +      # Snapshot tests require syrupy<4
> +      "tests/snapshot_tests/test_snapshots.py"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # RuntimeError: There is no current event loop in thread 'MainThread'.

```suggestion
      # RuntimeError: There is no current event loop in thread 'MainThread'.
      # https://github.com/Textualize/textual/issues/5511
```
