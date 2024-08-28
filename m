From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:55:36 +0000
Message-ID: <331011.rc1734366340@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734366340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -1,91 +1,140 @@
> [...]
> +        # Fix build on macOS 13 (cherry-picked from 0.10-dev)
> +        ./0.9/001-0.9-bump-macos-supported-version.patch
> +      ]
> +      ++
> +        lib.optional (lib.versions.majorMinor finalAttrs.version == "0.19")
> +          # Backport alignment related panics from zig-master to 0.10.
> +          # Upstream issue: https://github.com/ziglang/zig/issues/14559
> +          ./0.10/001-0.10-macho-fixes.patch;

I think we should move the patches all in a directory and prefix them with the version instead.
