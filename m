From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: fix update script
Date: Mon, 01 Apr 2024 20:34:23 +0000
Message-ID: <300699.rc1546817475@nixpkgs.nixlore.dev>
In-Reply-To: <300699.patch.94e7d0dd01d6@nixpkgs.nixlore.dev>
References: <300699@nixpkgs.nixlore.dev> <300699.patch.94e7d0dd01d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300699#discussion_r1546817475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
> @@ -3,11 +3,10 @@
>  
>  set -x -eu -o pipefail
>  
> -ETCD_VERSION_MAJOR_MINOR=`basename "$PWD"`
> -
> +ETCD_PATH="$(dirname "$0")"
> +ETCD_VERSION_MAJOR_MINOR=`basename $ETCD_PATH`

```suggestion
ETCD_VERSION_MAJOR_MINOR=$(basename $ETCD_PATH)
```
