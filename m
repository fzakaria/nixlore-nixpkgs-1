From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:01:11 +0000
Message-ID: <413657.rc2132259065@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132259065
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/update.sh b/pkgs/by-name/ex/expo-orbit/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
> +}
> +
> +EXPO_VER=$(curl -s https://api.github.com/repos/expo/orbit/releases/latest | jq -r '.tag_name | ltrimstr("expo-orbit-v")')
> +
> +EXPO_LINUX_X64_SHA256=$(fetch_arch "$EXPO_VER" "amd64")
> +
> +sed -i "s/version = \".*\"/version = \"$EXPO_VER\"/" "$NIX_DRV"

We have established tools for this - it's called `update-source-version`, which is available under `common-updater-scripts`
