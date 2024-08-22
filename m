From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: added updateScript
Date: Thu, 22 Aug 2024 06:56:55 +0000
Message-ID: <334081.rc1726459620@nixpkgs.nixlore.dev>
In-Reply-To: <334081.patch.5d5a33a8e3c8@nixpkgs.nixlore.dev>
References: <334081@nixpkgs.nixlore.dev> <334081.patch.5d5a33a8e3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334081#discussion_r1726459620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/update.sh b/pkgs/by-name/lo/loopwm/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gnused
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +if [[ ! "$(basename "$ROOT")" == "loopwm" || ! -f "$ROOT/package.nix" ]]; then

Why not replace this with cd $(basename $0) ?
