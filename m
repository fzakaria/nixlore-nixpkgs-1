From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Thu, 07 Mar 2024 06:06:12 +0000
Message-ID: <292928.rc1515593229@nixpkgs.nixlore.dev>
In-Reply-To: <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.patch.aa9b78da891f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1515593229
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

haven't seen an update posted yet. this might need to be `nix-hash --to-sri` as `nix hash` is experimental and can generate an error if the magic config settings are not set.
