From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 13:09:23 +0000
Message-ID: <324302.rc1664166891@nixpkgs.nixlore.dev>
In-Reply-To: <324302.rc1664093140@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.rc1664093140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664166891
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/update.sh b/pkgs/servers/mail/mailpit/update.sh
> @@ -0,0 +1,73 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
> +
> +set -x -euo pipefail
> +
> +OWNER=axllent
> +REPO=mailpit
> +

I'd like to keep that as it's used multiple times (L9 and L34). So if the Repo would be moved in the future it only needs to be changed once and no occurrence can be missed.
