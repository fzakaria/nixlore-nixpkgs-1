From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Sun, 08 Dec 2024 15:21:55 +0000
Message-ID: <355484.rc1874923555@nixpkgs.nixlore.dev>
In-Reply-To: <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1874923555
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch b/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch
> @@ -0,0 +1,80 @@
> [...]
> + 	echo "Checking for updates..." 1>&2
> + 	fetched_tag_name=$(curl -sL $RELEASE_API_URL | jq -r '.tag_name')
> +@@ -176,7 +140,6 @@ init)
> + 	init
> + 	;;
> + *)
> +-	auto_check_update
> + 	directory=$(git worktree list --porcelain | sed -n '/'"${arg:-.}"'/{s/^worktree\s*//p;q}')

```suggestion
 	directory=$(git worktree list --porcelain 2> /dev/null | sed -n '/'"${arg:-.}"'/{s/^worktree\s*//p;q}')
```
