From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:02:24 +0000
Message-ID: <413657.rc2132261015@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132261015
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/update.sh b/pkgs/by-name/ex/expo-orbit/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +"
> +}
> +
> +replace_sha() {
> +  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
> +}
> +
> +EXPO_VER=$(curl -s https://api.github.com/repos/expo/orbit/releases/latest | jq -r '.tag_name | ltrimstr("expo-orbit-v")')

Similarly, this is available as `list-git-tags` (grep for it in the repo to see how it's used)
