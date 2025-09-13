From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Sat, 13 Sep 2025 12:05:57 +0000
Message-ID: <329995.rc2346498062@nixpkgs.nixlore.dev>
In-Reply-To: <329995.patch.3552edefc035@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev> <329995.patch.3552edefc035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#discussion_r2346498062
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -47,10 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> +          useLLVM = false;
> +        };
> +      };
> +    }).overrideAttrs
> +      (
> +        f: p: {
> +          hardeningDisable = p.hardeningDisable or [ ] ++ [ "stackprotector" ];
> +        }

If we have to disable stackprotector based on either the hostPlatform or doFakeLibgcc, that should happen centrally in the compiler-rt expression so it doesn't need to be repeated every time somebody wants to override one of those.
