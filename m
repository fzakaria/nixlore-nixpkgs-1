From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-lsp-black: fix tests for black 24.3.0+
Date: Mon, 15 Apr 2024 06:48:57 +0000
Message-ID: <303044.rc1565255509@nixpkgs.nixlore.dev>
In-Reply-To: <303044.patch.7a6ef81d9dcc@nixpkgs.nixlore.dev>
References: <303044@nixpkgs.nixlore.dev> <303044.patch.7a6ef81d9dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303044#discussion_r1565255509
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -24,14 +24,20 @@ buildPythonPackage rec {
> [...]
>        })
> +    ++ lib.optional
> +      (with lib; versionAtLeast black.version "24.3.0")
> +      (fetchpatch {
> +        url = "https://github.com/python-lsp/python-lsp-black/commit/9298585a9d14d25920c33b188d79e820dc98d4a9.patch";
> +        hash = "sha256-4u0VIS7eidVEiKRW2wc8lJVkJwhzJD/M+uuqmTtiZ7E=";
> +      })
>      ++ [ ];

```suggestion
      });
```
