From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 01:43:08 +0000
Message-ID: <274052.rc1441183425@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441183425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/update.sh b/pkgs/servers/draupnir/update.sh
> @@ -0,0 +1,19 @@
> [...]
> +  echo "Draupnir is up-to-date: $currentVersion"
> +  exit 0
> +else
> +  echo "We are out of date..."
> +fi
> +
> +update-source-version draupnir "$latestVersion"
> +sed -i 's/hash = "sha256.*/hash = "'`nix-hash --type sha256 --flat --base32 --sri <(curl https://raw.githubusercontent.com/the-draupnir-project/Draupnir/HEAD/yarn.lock)`'";/' pkgs/servers/draupnir/default.nix

You've been using `sha256` for `src` and `hash` for `yarnLock` so you could keep this substitution simpler. But this is really prone to breakage.

You could use `nix eval -f $(git rev-parse --show-toplevel)/default.nix --raw draupnir.offlineCache.outputHash` to get the relevant hash value and replace that.
