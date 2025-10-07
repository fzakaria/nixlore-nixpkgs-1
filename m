From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 07 Oct 2025 00:44:43 +0000
Message-ID: <266880.rc2409045051@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r2409045051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/update.sh b/pkgs/by-name/do/docuseal/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +bundix --lock --lockfile="$repo/Gemfile.lock" --gemfile="$repo/Gemfile" --gemset="$dir/gemset.nix"
> +
> +# patch yarn.lock
> +sed -i 's$, "@hotwired/turbo@https://github.com/docusealco/turbo#main"$$g' "$repo/yarn.lock"
> +
> +# calc yarn hash
> +YARN_HASH="$(prefetch-yarn-deps "$repo/yarn.lock")"
> +YARN_HASH="$(nix hash to-sri --type sha256 "$YARN_HASH")"

This is an experimental cli command, so the `--extra-experimental-features nix-command` flag should be passed in
