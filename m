From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.12.2 -> 1.12.3
Date: Mon, 09 Jun 2025 11:45:32 +0000
Message-ID: <415243.rc2135573307@nixpkgs.nixlore.dev>
In-Reply-To: <415243.rc2135557143@nixpkgs.nixlore.dev>
References: <415243@nixpkgs.nixlore.dev> <415243.rc2135557143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415243#discussion_r2135573307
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

> I honestly don't know why it was there in the first place and it seemed unnecessary so I gave it a try without it, which worked.

Unvendored esbuilds are usually needed, if the upstream lockfile does not have locks for esbuild binaries for all platforms we need. A lot of projects only include binaries for x86_64-linux and some darwin platforms. I guess something in the dependency tree of vencord has fixed this, which is why it's seemingly not needed anymore
