From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 14 Oct 2024 07:55:52 +0000
Message-ID: <348402.rc1798936698@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1798936698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dotultimate/default.nix b/pkgs/development/tools/misc/dotultimate/default.nix
> @@ -0,0 +1,241 @@
> [...]
> +          local jetbrains_platform="$2"
> +
> +          local download=$(jq -r ".downloads[\"$jetbrains_platform\"]" <<< "$latest_release")
> +          local download_url=$(jq -r '.link' <<< "$download")
> +          local download_sha256=$(curl -s "$(jq -r ".checksumLink" <<< "$download")" | cut -d ' ' -f1)
> +
> +          update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$download_sha256" "$download_url" \
> +            --system="$system" --ignore-same-version

`--system="$system"` does not really work – for example, it is not generally possible to use it to update Darwin source on Linux. I really need to remove it.

Instead, I would recommend exposing the sources in `passthru` and then updating it as attributes, for example: https://github.com/NixOS/nixpkgs/blob/ad8d476b53bd39c93b33d6542eade24230114ac8/pkgs/by-name/gk/gk-cli/package.nix#L45-L115
