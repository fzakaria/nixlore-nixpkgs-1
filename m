From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 05 Mar 2025 08:36:48 +0000
Message-ID: <387173.rc1980933711@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1980691313@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1980691313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1980933711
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

We actually just want `binSh` gone. We're already adding the parent dir of `shell` onto `PATH`. `bashInteractive` already has `bin/bash` and `bin/sh` in its output.

That way if someone for some reason uses `${zsh}/bin/zsh`, `bashInteractive` doesn't unexpectedly creep in again.

It would just prevent `#!/bin/sh` shebangs which are bad practice anyways. `#!/usr/bin/env {exec}` is preferred and still supported with the `usrBinEnv` derivation in `contents`.
