From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Init deno language support
Date: Thu, 11 Jul 2024 08:23:46 +0000
Message-ID: <326003.rc1673612431@nixpkgs.nixlore.dev>
In-Reply-To: <326003.patch.39816c719637@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev> <326003.patch.39816c719637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003#discussion_r1673612431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/buildDenoApplication.nix b/pkgs/build-support/deno/buildDenoApplication.nix
> @@ -0,0 +1,474 @@
> [...]
> +
> +  # References used:
> +  # pkgs/build-support/rust/build-rust-package/default.nix
> +  # pkgs/build-support/node/build-npm-package/default.nix
> +  # pkgs/build-support/go/module.nix
> +  # 
> +  # Looked at and didnt understand:
> +  # pkgs/development/compilers/nim/build-nim-package.nix

`build-nim-package.nix` is convoluted and hard to understand because it uses fixed-point style right off, it does lockfile processing, and it has a function for overriding the lockfile.

The solution might be too much of a hack to be a good example but think the Nim problem is conceptually similar to Dino in that the Nim package description format and lockfiles are not reproducible by Nix standards. The current Nim solution is to use a tool to create a Nix specific lockfile when manually updating packages and commit the lockfile into Nixpkgs. There isn't anything so show that this will scale well into the future.

The solution that I've been working on is to [reuse](https://git.sr.ht/~ehmry/nim_lk#nimble-to-cyclonedx-sbom) an independent software-bill-of-materials standard and add some Nix annotations but nothing has been merged to Nixpkgs. This comes with an alternative implementation of `build-nim-package.nix` - [build-nim-sbom.nix](https://git.sr.ht/~ehmry/nim_lk/tree/trunk/build-nim-sbom.nix).
