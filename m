From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sat, 21 Dec 2024 16:32:49 +0000
Message-ID: <330567.rc1894654628@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1894653309@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1894653309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894654628
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -205,7 +205,7 @@ let
>          useLLVM = true;
>          linker = "lld";
>        };
> -    };
> +    } else lib.warn "Darwin uses LLVM so utilizing pkgsLLVM on Darwin is redundant and leads to an infinite recursion error." {};

This seems related:

https://github.com/NixOS/nixpkgs/blob/48b8a5d743cb569ddd71b2ad31eef12b7139d0d0/pkgs/development/compilers/llvm/common/libcxx/default.nix#L137-L138

When I add `!stdenv.hostPlatform.isDarwin` to that list, the infinite recursion is gone.

But I have no idea whether that makes any sense and didn't try to build with it.
