From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add actionlint script and fix linting errors
Date: Fri, 22 Nov 2024 08:49:35 +0000
Message-ID: <358087.rc1853520845@nixpkgs.nixlore.dev>
In-Reply-To: <358087.patch.eeb87082a9c5@nixpkgs.nixlore.dev>
References: <358087@nixpkgs.nixlore.dev> <358087.patch.eeb87082a9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358087#discussion_r1853520845
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint-actions.sh b/.github/workflows/lint-actions.sh
> @@ -0,0 +1,4 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash actionlint shellcheck -I nixpkgs=../..
> +SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
> +actionlint $SCRIPT_DIR/*.yml

```suggestion
actionlint
```
1) shellcheck: Double quote to prevent globbing and word splitting.
2) `.github/workflows/check-maintainers-sorted.yaml` will be matched by `*.yml`
3) With no argument, actionlint finds all workflow files in the current repository and checks them. You can run `actionlint` in `pkgs/by-name/<foobar>`, it still works.
