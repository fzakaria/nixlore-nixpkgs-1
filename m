From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 19:41:55 +0000
Message-ID: <419337.rc2258108050@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258108050
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +rev=`curl -L https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/applications/networking/browsers/chromium/info.json | jq -r '.chromium.deps.gn.rev'`
> +
> +commit_time=`curl "https://gn.googlesource.com/gn/+/$rev?format=json" \
> +  | sed "s/)]}'//" \
> +  | jq -r ".committer.time" \
> +  | awk '{print $2, $3, $5, $4 $6}'`
> +
> +version="0-unstable-`date -d"$commit_time" -I`"

This reintroduces one's local timezone.
You want to use at the very least `TZ= date` here.
