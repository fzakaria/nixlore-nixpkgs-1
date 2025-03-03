From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: also apply GOTOffsetMap to versions 15 and 16
Date: Mon, 03 Mar 2025 07:23:02 +0000
Message-ID: <384367.rc1976988933@nixpkgs.nixlore.dev>
In-Reply-To: <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
References: <384367@nixpkgs.nixlore.dev> <384367.patch.6bb73a887270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384367#discussion_r1976988933
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -374,6 +381,9 @@ let
>                stripLen = 1;
>              })
>            ]
> +          # Fixes segfaults on aarch64-linux
> +          # https://github.com/numba/numba/issues/9109
> +          ++ [ (metadata.getVersionFile "llvm/clear-GOTOffsetMap-when-resetting-GOT-section") ]

```suggestion
          ++ [ (metadata.getVersionFile "llvm/clear-GOTOffsetMap-when-resetting-GOT-section.patch") ]
```
