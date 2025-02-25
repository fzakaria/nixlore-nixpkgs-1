From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laravel: 5.9.2 -> 5.14.0
Date: Tue, 25 Feb 2025 14:51:37 +0000
Message-ID: <385030.rc1969943843@nixpkgs.nixlore.dev>
In-Reply-To: <385030.patch.d5a490df50f8@nixpkgs.nixlore.dev>
References: <385030@nixpkgs.nixlore.dev> <385030.patch.d5a490df50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385030#discussion_r1969943843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laravel/update.sh b/pkgs/by-name/la/laravel/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +set -eou pipefail
> +
> +PACKAGE_NAME="laravel"
> +PACKAGE_VERSION=$(nix eval --raw -f. $PACKAGE_NAME.version)
> +PACKAGE_DIR="$(dirname "${BASH_SOURCE[0]}")"
> +
> +# Get latest version from git
> +GIT_VERSION="$(curl --silent "https://api.github.com/repos/laravel/installer/releases/latest" | jq '.tag_name' --raw-output)"

```suggestion
GIT_VERSION="$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/laravel/installer/releases/latest" | jq '.tag_name' --raw-output)"
```
