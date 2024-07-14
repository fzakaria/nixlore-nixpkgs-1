From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: added passthru.updateScript
Date: Sun, 14 Jul 2024 16:37:30 +0000
Message-ID: <326590.rc1677167108@nixpkgs.nixlore.dev>
In-Reply-To: <326590.patch.89f29219567e@nixpkgs.nixlore.dev>
References: <326590@nixpkgs.nixlore.dev> <326590.patch.89f29219567e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326590#discussion_r1677167108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2-bin/update.sh b/pkgs/by-name/pc/pcsx2-bin/update.sh
> @@ -0,0 +1,13 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gnused common-updater-scripts
> +
> +set -eou pipefail
> +
> +version="$(curl --silent "https://api.github.com/repos/PCSX2/pcsx2/releases" | jq '.[0].tag_name' --raw-output | sed 's/^v//')"

```suggestion
version="$(curl --silent --fail ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/PCSX2/pcsx2/releases" | jq '.[0].tag_name' --raw-output | sed 's/^v//')"
```
