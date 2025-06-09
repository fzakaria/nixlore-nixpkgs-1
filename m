From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.12.2 -> 1.12.3
Date: Mon, 09 Jun 2025 11:32:05 +0000
Message-ID: <415243.rc2135557143@nixpkgs.nixlore.dev>
In-Reply-To: <415243.patch.7b94aa96ee74@nixpkgs.nixlore.dev>
References: <415243@nixpkgs.nixlore.dev> <415243.patch.7b94aa96ee74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415243#discussion_r2135557143
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -36,20 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            repo = "esbuild";
> -            rev = "v${final.version}";
> -            hash = "sha256-vrhtdrvrcC3dQoJM6hWq6wrGJLSiVww/CNPlL1N5kQ8=";
> -          };
> -          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
> -        }
> -      )
> -    );

Could you document why you removed this in the commit for future reference? Both `pkgsCross.aarch64-multiplatform.vencord` on x86_64-linux and `vencord` on aarch64-linux build fine without the devendored esbuild, so the change seems okay
