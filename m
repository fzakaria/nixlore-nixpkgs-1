From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-08-01
Date: Thu, 01 Aug 2024 11:16:17 +0000
Message-ID: <331507.rc1699972198@nixpkgs.nixlore.dev>
In-Reply-To: <331507.patch.b8a80e15e5a9@nixpkgs.nixlore.dev>
References: <331507@nixpkgs.nixlore.dev> <331507.patch.b8a80e15e5a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331507#discussion_r1699972198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -1,64 +1,14 @@
> [...]
> -"hash": "$HASH",
> -"url": "$URL",
> -"version": "$VERSION",
> -"description": $DESCRIPTION,
> -"homepage": "$HOMEPAGE"
> -},
> -EOF
> +APPS=`cat nextcloud-apps.json | jq -r 'keys|.[]' | sed -z 's/\n/,/g;s/,$/\n/'`

```suggestion
APPS=$(cat nextcloud-apps.json | jq -r 'keys|.[]' | sed -z 's/\n/,/g;s/,$/\n/')
```
