From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 124.0.6367.201 -> 125.0.6422.60
Date: Wed, 15 May 2024 13:20:58 +0000
Message-ID: <311923.rc1601637412@nixpkgs.nixlore.dev>
In-Reply-To: <311923.rc1601610918@nixpkgs.nixlore.dev>
References: <311923@nixpkgs.nixlore.dev> <311923.rc1601610918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311923#discussion_r1601637412
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -146,10 +146,11 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>        #!/usr/bin/env nix-shell
>        #!nix-shell -i bash -p curl jq common-updater-scripts
> +      set -euo pipefail
>        url="https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/stable/versions/all/releases"
> -      response=$(curl --silent $url)
> -      version=$(jq ".releases[0].version" --raw-output <<< "$response")
> -      update-source-version ${finalAttrs.pname} "$version" --ignore-same-hash
> +      response="$(curl --silent $url)"

Ah I see -- yes sorry I missed that nuance in your last response. Fixing
