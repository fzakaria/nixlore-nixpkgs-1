From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-dart: add passthru.updateScript
Date: Wed, 17 Apr 2024 16:05:58 +0000
Message-ID: <282445.rc1569099716@nixpkgs.nixlore.dev>
In-Reply-To: <282445.patch.7284a2000ace@nixpkgs.nixlore.dev>
References: <282445@nixpkgs.nixlore.dev> <282445.patch.7284a2000ace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282445#discussion_r1569099716
X-GitHub-Login: pbsds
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

```suggestion
while ! test -f flake.nix; do cd .. ; done
```
