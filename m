From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 00:30:28 +0000
Message-ID: <368171.rc1898764453@nixpkgs.nixlore.dev>
In-Reply-To: <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898764453
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -40,14 +49,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>        url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
>        version=$(echo "$url" | jq -r '.version')
> -      update-source-version raycast "$version" --file=./pkgs/by-name/ra/raycast/package.nix
> +
> +      arm_url="https://releases.raycast.com/releases/$version/download?build=arm"
> +      x86_url="https://releases.raycast.com/releases/$version/download?build=x86_64"
> +
> +      arm_hash=$(nix hash to-sri --type sha256 "$(nix-prefetch-url "$arm_url")")

This looks like [recursive-nix](https://nix.dev/manual/nix/2.24/development/experimental-features.html?highlight=recursive#xp-feature-recursive-nix) to me
IIRC experimental features should be avoided in nixpkgs if possible
Relevant discussion: https://discourse.nixos.org/t/best-approach-for-updatescript-when-there-are-multiple-hashes/42897
