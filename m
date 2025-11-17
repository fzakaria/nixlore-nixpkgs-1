From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:38:17 +0000
Message-ID: <423867.rc2535305207@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.d6f3fdc6d921@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.d6f3fdc6d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535305207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/update.sh b/pkgs/by-name/da/dawarich/update.sh
> @@ -0,0 +1,39 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p bundix curl jq nix-update nix-prefetch-github prefetch-npm-deps gnused
> +set -e
> +
> +OWNER="Freika"
> +REPO="dawarich"
> +
> +old_version=$(nix-instantiate --eval -A 'dawarich.version' default.nix | tr -d '"' || echo "0.0.1")

```suggestion
old_version=$(nix-instantiate --eval -A 'dawarich.version' default.nix | tr -d '"')
```
lets rather hard fail to not add confusing logging on r-ryantm
