From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sat, 21 Dec 2024 16:22:51 +0000
Message-ID: <330567.rc1894653309@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894653309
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

Hm, I wonder whether we can do better than that. I hit this infinite recursion in #303849.

Imho, this should be come just a no-op. For example `pkgsLinux` on linux also works. Or `pkgsMusl.pkgsMusl` etc.

I wonder why this isn't a problem on other systems, where LLVM is used by default?

Consider `pkgsCross.x86_64-freebsd.pkgsLLVM.stdenv`, which evaluates fine.
