From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Mon, 14 Oct 2024 19:30:55 +0000
Message-ID: <288642.rc1799984955@nixpkgs.nixlore.dev>
In-Reply-To: <288642.rc1781300392@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.rc1781300392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r1799984955
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
> @@ -1,8 +1,37 @@
> [...]
> +    fi
> +    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")
> +    # Set version number to a random number first to force update to happen
> +    update-source-version $system "grafanaPlugins.${plugin_name}" $RANDOM "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +    update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
> +}
> +
> +if echo "$api_response" | jq -e .packages.any; then

Alright, fixed both this and the output from curl too. Should be good to go now.
