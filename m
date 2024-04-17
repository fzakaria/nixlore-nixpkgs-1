From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stats: add passthru.updateScript
Date: Wed, 17 Apr 2024 04:32:25 +0000
Message-ID: <304047.rc1568200782@nixpkgs.nixlore.dev>
In-Reply-To: <304047.patch.a359b46f7f72@nixpkgs.nixlore.dev>
References: <304047@nixpkgs.nixlore.dev> <304047.patch.a359b46f7f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304047#discussion_r1568200782
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -25,12 +30,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> +  passthru.updateScript = lib.getExe (writeShellApplication {
> +    name = "stats-update-script";
> +    runtimeInputs = [ curl jq common-updater-scripts ];
> +    text = ''
> +      set -euo pipefail
> +      url="$(curl --silent "https://api.github.com/repos/exelban/stats/tags?per_page=1")"
> +      version=$(echo "$url" | jq -r '.[0].name' | cut -c 2-)

probbaly want to double quote this one too
