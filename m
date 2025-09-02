From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Tue, 02 Sep 2025 13:05:33 +0000
Message-ID: <288642.rc2316035075@nixpkgs.nixlore.dev>
In-Reply-To: <288642.patch.31483e284748@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.patch.31483e284748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r2316035075
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
> @@ -1,8 +1,46 @@
> [...]
> +    # operation of this script.)
> +    update-source-version $system "grafanaPlugins.${plugin_name}" $RANDOM "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
> +    update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
> +}
> +
> +if echo "$api_response" | jq -e .packages.any > /dev/null; then
> +    # the package contains an "any" package, so there should be only one zipHash.
> +    update "any"

IDK if this is the right approach.

For example https://github.com/NixOS/nixpkgs/pull/435531 has an `any` attribute now. But I looked at it and it just contains the binaries for all platforms. which makes the plugin kind of big.   But the update script fails to update the old hashes that were already in place :/
