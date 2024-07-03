From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 12:14:07 +0000
Message-ID: <324302.rc1664092808@nixpkgs.nixlore.dev>
In-Reply-To: <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664092808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/update.sh b/pkgs/servers/mail/mailpit/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
> +
> +set -x -euo pipefail
> +
> +OWNER=axllent
> +REPO=mailpit
> +
> +TARGET_TAG="$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')"

This should optionally take a GITHUB_TOKEN

```suggestion
TARGET_TAG="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} https://api.github.com/repos/axllent/mailpit/releases/latest | jq -r '.tag_name')"
```
