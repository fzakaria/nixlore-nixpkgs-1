From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 21:29:17 +0000
Message-ID: <419337.rc2258353210@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258353210
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh
> @@ -0,0 +1,26 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p git jq curl nurl
> +
> +set -ex
> +
> +NIXPKGS_PATH=`git rev-parse --show-toplevel`
> +SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

Nit: Consider using `$()` instead of `` ` `` here too. Or at least make it consistent.

```suggestion
NIXPKGS_PATH=$(git rev-parse --show-toplevel)
SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
```
