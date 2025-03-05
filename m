From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 05 Mar 2025 04:52:35 +0000
Message-ID: <387173.rc1980691313@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1980691313
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1108,165 +1110,205 @@ rec {
> [...]
> +      # nix-shell proper relies on a startup file. Startup files are only run with certain (non-)interactive + (non-)login shell permutations.
> +      #
> +      # https://www.gnu.org/software/bash/manual/html_node/Bash-Startup-Files.html
> +      #
> +      # Use a nix-shell shim as the OCI container entrypoint instead.
> +      #
> +
> +      path = lib.makeSearchPath "" (

Might need to add the `sh` symlink as well.

We may need to swap `binSh` for a helper-specific derivation that symlinks the supplied `shell` path instead.
