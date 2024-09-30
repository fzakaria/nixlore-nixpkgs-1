From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Mon, 30 Sep 2024 14:53:10 +0000
Message-ID: <288642.rc1781294843@nixpkgs.nixlore.dev>
In-Reply-To: <288642.patch.31483e284748@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.patch.31483e284748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1781294843
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
> @@ -1,8 +1,37 @@
> [...]
> +    if echo "$pkg" | jq -er .sha256 > /dev/null; then
> +        local hash="$(echo "$pkg" | jq -er .sha256)"
> +    else
> +        # Some packages only have an md5 hash. Download the file for hash computation.
> +        local urlPath="$(echo "$pkg" | jq -er .downloadUrl)"
> +        local hash="$(nix-prefetch-url --type sha256 --name "$plugin_name" "https://grafana.com$urlPath")"
> +    fi
> +    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")

I think this is a place where you want a quote.
