From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Fri, 23 Aug 2024 23:02:14 +0000
Message-ID: <335989.rc1729589772@nixpkgs.nixlore.dev>
In-Reply-To: <335989.patch.62fa341dba29@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev> <335989.patch.62fa341dba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#discussion_r1729589772
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oama/update.sh b/pkgs/by-name/oa/oama/update.sh
> @@ -0,0 +1,21 @@
> [...]
> +set -euo pipefail
> +
> +# This is the directory of this update.sh script.
> +script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
> +derivation_file="${script_dir}/generated-package.nix"
> +latest_version="$(curl --silent https://api.github.com/repos/pdobsan/oama/releases/latest | jq --raw-output '.tag_name')"
> +
> +echo "Updating nixfmt-rfc-style to version ${latest_version}."

```suggestion
echo "Updating oama to version ${latest_version}."
```
