From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Tue, 24 Sep 2024 20:24:11 +0000
Message-ID: <336992.rc1774031687@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.40e86f85c34e@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.40e86f85c34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1774031687
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-idf/update.sh b/pkgs/by-name/es/esp-idf/update.sh
> @@ -0,0 +1,23 @@
> [...]
> +version=$(jq -r 'map(.tag_name) | sort | map(select(contains("-") | not))[-1]' <<< "$info_json")
> +url=$(jq -r "map(select(.tag_name == \"$version\"))[0].assets[0].browser_download_url" <<< "$info_json")
> +hash=$(nurl -H "$url")
> +tools_json=$(curl -sSLf "https://raw.githubusercontent.com/espressif/esp-idf/$version/tools/tools.json")
> +tools=$(jq -f "$SCRIPT_DIR/tools.jq" <<< "$tools_json")
> +
> +jq -n \
> +    --arg version "${version/v}" \

Can you use `--sort-keys` here? That makes future diffs smaller.
