From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Mon, 22 Sep 2025 11:22:21 +0000
Message-ID: <390321.rc2367782630@nixpkgs.nixlore.dev>
In-Reply-To: <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2367782630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/update.sh b/pkgs/by-name/fo/foldit/update.sh
> @@ -0,0 +1,88 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq
> +
> +set -x -eu -o pipefail
> +
> +OLD_PWD="$(pwd)"
> +cd "$(dirname "$(readlink -f "$0")")"

```suggestion
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")"
```
The script is not being sourced, hence we do not need to cd back
