From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 01:22:14 +0000
Message-ID: <368171.rc1898770511@nixpkgs.nixlore.dev>
In-Reply-To: <368171.rc1898764453@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.rc1898764453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898770511
X-GitHub-Login: 4evy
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

https://github.com/NixOS/nixpkgs/blob/3d4cb9fb03cb8cb5bdf6c52ce00be948357a63ac/pkgs/by-name/ra/raycast/package.nix#L71-L72

As a workaround, I'm using `curl` and `openssl` to create the same output that those two nix commands would have given me
