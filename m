From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Mon, 03 Mar 2025 07:55:14 +0000
Message-ID: <384367.rc1977026232@nixpkgs.nixlore.dev>
In-Reply-To: <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev> <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#discussion_r1977026232
X-GitHub-Login: paparodeo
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
> +                && (lib.versionOlder (lib.versions.major metadata.release_version) "18")

```suggestion
                && (lib.versionOlder (lib.versions.major metadata.release_version) "17")
```

patch is already applied in llvm-17:
https://github.com/llvm/llvm-project/blob/6009708b4367171ccdbf4b5905cb6a803753fe18/llvm/lib/ExecutionEngine/RuntimeDyld/RuntimeDyldELF.cpp#L2413
