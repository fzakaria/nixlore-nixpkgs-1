From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Fri, 14 Jun 2024 08:34:02 +0000
Message-ID: <317185.rc1639478188@nixpkgs.nixlore.dev>
In-Reply-To: <317185.rc1638810158@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.rc1638810158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1639478188
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/update.sh b/pkgs/by-name/pl/platformsh/update.sh
> @@ -0,0 +1,16 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +
> +version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
> +    curl -s https://api.github.com/repos/platformsh/cli/releases/latest | jq -e -r ".tag_name")

Thanks look like my copy paste skills should improve https://github.com/NixOS/nixpkgs/pull/319781
