From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Mon, 03 Mar 2025 09:15:56 +0000
Message-ID: <384367.rc1977137366@nixpkgs.nixlore.dev>
In-Reply-To: <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev> <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#discussion_r1977137366
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -452,14 +452,21 @@ let
> [...]
> -              hash = "sha256-Ot45P/iwaR4hkcM3xtLwfryQNgHI6pv6ADjv98tgdZA=";
> -            })
> -          ]
> +          ++
> +            lib.optionals
> +              (
> +                (lib.versionAtLeast (lib.versions.major metadata.release_version) "14")
> +                && (lib.versionOlder (lib.versions.major metadata.release_version) "17")

This doesn't do what the commit message says — is it supposed to be applied to version 17 or not?

```
nix-repl> lib.versionOlder "17.0.6" "17"
false
```
