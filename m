From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 13 Jan 2025 12:16:05 +0000
Message-ID: <369283.rc1913098482@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912529640@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912529640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1913098482
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  typstDeps = [ typstPackages.oxifmt ];
> +
> +  prePatch = ''
> +    patchShebangs --build scripts/package
> +  '';
> +
> +  buildPhase = ''

That makes sense. Notes to the fix: 1) I skip the `justBuildPhase` as there is no build flag in their justfile; 2) I choose to continue using `installPhase` defined in `buildTypstPackage` as it query `typst.toml` to remove excluded files.

For temporary directory, I would argue it is better than using the current directory as it is clear to us which files we want to keep and better than using a subdirectory as it puts no assumption on the name of the build directory.
