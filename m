From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 13:23:26 +0000
Message-ID: <403032.rc2068657269@nixpkgs.nixlore.dev>
In-Reply-To: <403032.patch.f14f0b843c68@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev> <403032.patch.f14f0b843c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#discussion_r2068657269
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
> @@ -1,11 +1,27 @@
> [...]
> +curl --silent -f ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
> +    https://api.github.com/repos/etcd-io/etcd/releases > ${LATEST_TAG_RAWFILE}
> +
> +LATEST_TAG_NAME=$(cat ${LATEST_TAG_RAWFILE} | \
> +    jq -r 'map(select(.prerelease == false))' | \
> +    jq 'map(.tag_name)' | \
> +    grep -v -e rc | tail -n +2 | head -n -1 | sed 's|[", ]||g' | \
> +    sort -rV | grep -E "^v${MAJOR_VERSION}\.${MINOR_VERSION}\." | head -n1)

This is already done later in the file right?
