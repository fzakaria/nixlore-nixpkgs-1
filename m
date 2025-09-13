From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] grafanaPlugins: fix update script/add some interesting data source plugins
Date: Sat, 13 Sep 2025 13:16:12 +0000
Message-ID: <288642.rc2346609663@nixpkgs.nixlore.dev>
In-Reply-To: <288642.rc2316035075@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev> <288642.rc2316035075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642#discussion_r2346609663
X-GitHub-Login: Ma27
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

>  But the update script fails to update the old hashes that were already in place :/

Cannot reproduce in case of `yesoreyeram-infinity-datasource` (or to be precise, only when `zipHash = "hash for any"` is used).

I don't think this is much of an issue though since I'd expect it to be rather rare that a package switches from providing _only_ `packages.any` to providing per-system packages.

That being said, I agree that per-system packages are preferable when they exist. This is the case at least for `grafana-{github,googlesheets}-datasource` and `yesoreyeram-infinity-datasource`. @nagisa would you be willing to implement that?
