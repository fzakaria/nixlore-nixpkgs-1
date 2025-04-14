From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-runner: 1.6.1 -> 1.8.0
Date: Mon, 14 Apr 2025 19:29:01 +0000
Message-ID: <398130.rc2042809421@nixpkgs.nixlore.dev>
In-Reply-To: <398130.patch.d3f7e98831ab@nixpkgs.nixlore.dev>
References: <398130@nixpkgs.nixlore.dev> <398130.patch.d3f7e98831ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398130#discussion_r2042809421
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-runner/update.sh b/pkgs/by-name/vs/vscode-runner/update.sh
> @@ -0,0 +1,36 @@
> [...]
> +cd "$PACKAGE_DIR/.."
> +while ! test -f flake.nix; do cd ..; done
> +NIXPKGS_DIR="$PWD"
> +
> +# Get latest version number from GitHub
> +version="$(
> +  list-git-tags --url=https://github.com/Merrit/vscode-runner |
> +    rg '^v(.*)' -r '$1' |

for documentation and scripts, to improve readability and be more explicit, i recommend the long options when available

for example, in this case

```suggestion
    rg '^v(.*)' --replace '$1' |
```
