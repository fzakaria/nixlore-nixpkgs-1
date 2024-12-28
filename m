From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 01:32:03 +0000
Message-ID: <368171.rc1898771537@nixpkgs.nixlore.dev>
In-Reply-To: <368171.rc1898771374@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.rc1898771374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898771537
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -40,14 +56,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>        version=$(echo "$url" | jq -r '.version')
> -      update-source-version raycast "$version" --file=./pkgs/by-name/ra/raycast/package.nix
> +
> +      arm_url="https://releases.raycast.com/releases/$version/download?build=arm"
> +      x86_url="https://releases.raycast.com/releases/$version/download?build=x86_64"
> +
> +      arm_hash="sha256-$(curl -sL "$arm_url" | openssl dgst -sha256 -binary | openssl base64)"
> +      x86_hash="sha256-$(curl -sL "$x86_url" | openssl dgst -sha256 -binary | openssl base64)"

I would usually run `APP=raycast; nix-shell --pure ./maintainers/scripts/update.nix --argstr package "$APP"`
