From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 26 Apr 2025 15:56:43 +0000
Message-ID: <400351.rc2061414246@nixpkgs.nixlore.dev>
In-Reply-To: <400351.r2796178178@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.r2796178178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2061414246
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -346,6 +346,9 @@
>    There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
>    as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
>  
> +- `allowAliases` set to `false` now throws errors when accessing attributes from `pkgs/top-level/aliases.nix`. Added `allowVariants` to hold things like

I don't think that's a desirable change — one of the reasons to disable aliases is to get rid of throws when iterating over package sets. Usually that's only relevant for sets below the top level but I don't think we'd want the top level to work confusingly differently.
