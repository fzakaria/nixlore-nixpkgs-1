From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-dart: add passthru.updateScript
Date: Tue, 11 Jun 2024 22:00:38 +0000
Message-ID: <282445.rc1635525316@nixpkgs.nixlore.dev>
In-Reply-To: <282445.rc1569099716@nixpkgs.nixlore.dev>
References: <282445@nixpkgs.nixlore.dev> <282445.rc1569099716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282445#discussion_r1635525316
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-dart/update.sh b/pkgs/development/tools/protoc-gen-dart/update.sh
> @@ -0,0 +1,33 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p yq ripgrep common-updater-scripts dart
> +
> +set -xeu -o pipefail
> +
> +PACKAGE_DIR="$(realpath "$(dirname "$0")")"
> +cd "$PACKAGE_DIR/.."
> +while ! test -f default.nix; do cd .. ; done

I actually avoided using flake.nix here, since it's still a experimental feature.
I updated the logic to be more in line with what other update scripts do.
