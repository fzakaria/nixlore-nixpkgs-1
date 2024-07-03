From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: implement `passthru.updateScript`
Date: Wed, 03 Jul 2024 12:14:49 +0000
Message-ID: <324302.rc1664093658@nixpkgs.nixlore.dev>
In-Reply-To: <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev> <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302#discussion_r1664093658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/update.sh b/pkgs/servers/mail/mailpit/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +TMP="$(mktemp -d)"
> +trap 'rm -rf "$TMP"' exit
> +
> +NIXPKGS_MAILPIT_PATH=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/
> +VERSIONS_NIX="$NIXPKGS_MAILPIT_PATH/versions.nix"
> +
> +PREFETCH_JSON=$TMP/prefetch.json
> +nix-prefetch-git --rev "$TARGET_TAG" --url https://github.com/$OWNER/$REPO > "$PREFETCH_JSON"

```suggestion
nix-prefetch-git --rev "$TARGET_TAG" --url https://github.com/axllent/mailpit > "$PREFETCH_JSON"
```
