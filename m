From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_5: add update script
Date: Fri, 22 Mar 2024 17:22:45 +0000
Message-ID: <287047.rc1535935431@nixpkgs.nixlore.dev>
In-Reply-To: <287047.patch.5850999312f9@nixpkgs.nixlore.dev>
References: <287047@nixpkgs.nixlore.dev> <287047.patch.5850999312f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287047#discussion_r1535935431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +
> +set -x -eu -o pipefail
> +
> +ETCD_VERSION_MAJOR_MINOR=3.5
> +
> +ETCD_PKG_NAME=etcd_$(echo $ETCD_VERSION_MAJOR_MINOR | sed 's/[.]/_/g')
> +NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
> +ETCD_PATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

```suggestion
ETCD_PATH="$(dirname "$0")"
cd $ETCD_PATH || exit 1
```
I think that is a bit easier
