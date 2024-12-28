From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 01:29:52 +0000
Message-ID: <368171.rc1898771374@nixpkgs.nixlore.dev>
In-Reply-To: <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898771374
X-GitHub-Login: stepbrobd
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

could you tell me the command (how you would usually run the update script) you ran to test this? i've been relying on the ryan update bot too much these days
