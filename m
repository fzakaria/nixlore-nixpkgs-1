From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Mon, 08 Jul 2024 18:12:53 +0000
Message-ID: <325352.rc1669074913@nixpkgs.nixlore.dev>
In-Reply-To: <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1669074913
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +fi
> +
> +PACKAGE_NIX="$ROOT/package.nix"
> +LINUX_NIX="$ROOT/linux.nix"
> +DARWIN_NIX="$ROOT/darwin.nix"
> +
> +MIRU_LATEST_VER=$(curl -s "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/v//')
> +MIRU_CURRENT_VER=$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")

```suggestion
MIRU_LATEST_VER="$(curl -s "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/v//')"
MIRU_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
```
