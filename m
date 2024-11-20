From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordchatexporter-desktop: init at 2.44
Date: Wed, 20 Nov 2024 18:53:24 +0000
Message-ID: <353864.rc1850828153@nixpkgs.nixlore.dev>
In-Reply-To: <353864.rc1850822830@nixpkgs.nixlore.dev>
References: <353864@nixpkgs.nixlore.dev> <353864.rc1850822830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353864#discussion_r1850828153
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordchatexporter-desktop/updater.sh b/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
> +set -eo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +new_version="$(curl -s "https://api.github.com/repos/tyrrrz/DiscordChatExporter/releases?per_page=1" | jq -r '.[0].name')"

This was actually pretty much completely taken from the cli version of discordchatexporter. this should probably align there too then?
