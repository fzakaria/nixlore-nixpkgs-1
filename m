From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Wed, 03 Jul 2024 13:31:12 +0000
Message-ID: <323705.rc1664199997@nixpkgs.nixlore.dev>
In-Reply-To: <323705@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1664199997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less-css/plugins/clean-css/update.sh b/pkgs/by-name/le/less-css/plugins/clean-css/update.sh
> @@ -0,0 +1,31 @@
> [...]
> +
> +PACKAGE_DIR="$(realpath "$(dirname "$0")")"
> +cd "$PACKAGE_DIR/.."
> +while ! test -f flake.nix; do cd .. ; done
> +NIXPKGS_DIR="$PWD"
> +
> +latest_commit="$(
> +  curl https://api.github.com/repos/less/less-plugin-clean-css/branches/master \

```suggestion
  curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} https://api.github.com/repos/less/less-plugin-clean-css/branches/master \
```
otherwise you easily run into rate limits.
