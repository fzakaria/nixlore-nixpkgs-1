From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Tue, 02 Jan 2024 17:34:57 +0000
Message-ID: <278171.rc1439668354@nixpkgs.nixlore.dev>
In-Reply-To: <278171.rc1439657124@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev> <278171.rc1439657124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#discussion_r1439668354
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadershark/update.sh b/pkgs/by-name/sh/shadershark/update.sh
> @@ -0,0 +1,14 @@
> [...]
> +set -e
> +
> +data="$(curl "$repo_url/rss-log")"
> +
> +rev="$(echo "$data" | grep 'rev/' | head -n 1 | sed 's;^.*rev/\([^<]*\)[^$]*;\1;')"
> +rawTimestamp="$(echo "$data" | grep pubDate | head -n 1 | sed 's;^.*<pubDate>\([^<]*\)[^$]*;\1;')"
> +
> +new_version="$(date +%Y-%m-%d -d "$rawTimestamp")"

It is from the commit. The date matches the latest commit date.
