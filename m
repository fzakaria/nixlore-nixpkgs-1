From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Fri, 12 Sep 2025 07:58:03 +0000
Message-ID: <407091.rc2343341770@nixpkgs.nixlore.dev>
In-Reply-To: <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2343341770
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
> @@ -0,0 +1,121 @@
> [...]
> +cleanup() { rm -rf "$tmpPath"; }
> +trap cleanup EXIT
> +
> +# Fossil wants to write global configuration to $HOME/.fossil
> +# We'll let it write to the temp directory instead
> +export HOME="$tmpPath"
> +
> +echo "Fetching Fossil repository $url at revision $rev..." >&2

Why not `[ -t 1 ] && echo "Fetching Fossil repository $url at revision $rev…" >/dev/tty` instead of stderr? This message isn’t an error & downstream scripts could be tripped up non-errors are coming thru on stderr. If you just want info for users, I would prefer `>/dev/tty` (this also prevents chatter from stdout for the JSON output—which I assume is why stderr is being co-opted).
