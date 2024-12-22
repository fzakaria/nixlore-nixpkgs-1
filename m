From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Sun, 22 Dec 2024 15:33:02 +0000
Message-ID: <363449.rc1894971247@nixpkgs.nixlore.dev>
In-Reply-To: <363449.patch.f72b341556cf@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev> <363449.patch.f72b341556cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1894971247
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -1065,160 +1065,173 @@ let
> [...]
> -                fetchpatch {
> -                  url = "https://github.com/llvm/llvm-project/commit/5e2358c781b85a18d1463fd924d2741d4ae5e42e.patch";
> -                  hash = "sha256-UxIlAifXnexF/MaraPW0Ut6q+sf3e7y1fMdEv1q103A=";
> -                }
> -              );
> -      };
> -    }
> +        libc = if stdenv.targetPlatform.libc == "llvm" then libraries.libc-full else libraries.libc-overlay;

I think this attribute being for two different things depending on the platform is going to be confusing.
