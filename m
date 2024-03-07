From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Thu, 07 Mar 2024 06:09:18 +0000
Message-ID: <292928.rc1515595193@nixpkgs.nixlore.dev>
In-Reply-To: <292928.rc1515593229@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.rc1515593229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1515595193
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
> @@ -0,0 +1,60 @@
> [...]
> +}
> +
> +for sys in darwin linux; do
> +    url=$(resolve_url ${sys})
> +    version=$(get_version "${url}")
> +    if [[ ${version} != "$(json_get ".${sys}.version")" ]];
> +        then
> +            sri=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "${url}")")

or not -- i see `nix hash` in some other update.sh. `pkgs/tools/video/recyclarr/update.sh` and looks like it had an auto-update. https://github.com/NixOS/nixpkgs/pull/267039

and the update script has not run yet on warp-terminal. https://r.ryantm.com/log/warp-terminal/
