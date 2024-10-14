From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 14 Oct 2024 21:06:20 +0000
Message-ID: <348402.rc1800137399@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1798936698@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1798936698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1800137399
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

Hmm, might be the case that it works when a hash is specified, since that likely only needs eval. When hash is not provided, Nix will need to build the source derivation so that will fail without compatible builders.
