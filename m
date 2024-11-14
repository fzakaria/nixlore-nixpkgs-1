From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 12:08:02 +0000
Message-ID: <354119.rc1842112437@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.1b169c7edf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1842112437
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium-binaries/update.sh b/pkgs/by-name/pd/pdfium-binaries/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
> +
> +latestTag=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/bblanchon/pdfium-binaries/releases/latest | jq -r ".tag_name")
> +latestVersion=$(echo $latestTag | sed 's/^chromium\///')

Nit: You can strip the `chromium` prefix easily in jq itself :P
`jq -r '.tag_name | ltrimstr("chromium")'`
