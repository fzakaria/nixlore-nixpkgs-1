From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Sat, 26 Apr 2025 19:11:44 +0000
Message-ID: <387173.rc2061550738@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc2061456409@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc2061456409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2061550738
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1486,6 +1494,100 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
> [...]
> +  If set to `null`, some convenience contents are included:
> +
> +  - `/bin/sh`
> +    - Symlink to `${bashInteractive}/bin/bash`.
> +  - `/usr/bin/env`
> +    - Symlink to `${coreutils}/bin/env`.
> +
> +  _Default value:_ `null`.

Ah I forgot to copy this block from `streamLayeredImage` about its `contents` arg:

> All the contents specified by `contents` will be added as a final layer in the generated image. They will be added as links to the actual files (e.g. links to the store paths). The actual files will be added in previous layers.

Need to change it to something like:

> All the contents specified by `extraContents` along with the base contents from this helper will be added as a final layer in the generated image. They will be added as links to the actual files (e.g. links to the store paths). The actual files will be added in previous layers.
