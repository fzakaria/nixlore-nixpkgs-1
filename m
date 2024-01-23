From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdt-language-server: move to `pkgs/by-name`, set `passthru.updateScript`
Date: Tue, 23 Jan 2024 21:35:34 +0000
Message-ID: <280251.rc1464023549@nixpkgs.nixlore.dev>
In-Reply-To: <280251.r1839981145@nixpkgs.nixlore.dev>
References: <280251@nixpkgs.nixlore.dev> <280251.r1839981145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280251#discussion_r1464023549
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/jdt-language-server/update.sh b/pkgs/development/tools/language-servers/jdt-language-server/update.sh
> @@ -0,0 +1,22 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash --pure -p curl cacert libxml2 yq nix jq
> +
> +set -o errexit
> +set -o nounset

Usually just written `set -euo pipefail` (which also enables `pipefail` :-) ).

```suggestion
set -euo pipefail
```
