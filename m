From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Thu, 18 Dec 2025 23:41:13 +0000
Message-ID: <423867.rc2633032713@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.d6f3fdc6d921@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.d6f3fdc6d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633032713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/update.sh b/pkgs/by-name/da/dawarich/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +set -e
> +set -o pipefail
> +
> +OWNER="Freika"
> +REPO="dawarich"
> +
> +old_version=$(nix-instantiate --eval -A 'dawarich.version' default.nix | tr -d '"')
> +version=$(curl -s "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r ".tag_name")

```suggestion
version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r ".tag_name")
```
