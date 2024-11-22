From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 08:15:23 +0000
Message-ID: <357946.rc1853453275@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2453595579@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2453595579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853453275
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/update.sh b/pkgs/development/tools/phase/update.sh
> @@ -0,0 +1,49 @@
> [...]
> +    IFS=: read -r arch_name arch_target <<< "$arch"
> +
> +    # Get the SHA256 sum directly from the release assets
> +    checksum_url="https://github.com/$REPO/releases/download/v${VERSION}/phase_cli_${arch_target}_${VERSION}.zip.sha256"
> +    sha256sum=$(curl -sL "$checksum_url" | cut -d' ' -f1)
> +
> +    # Convert the SHA256 Hex hash to base64 for SRI
> +    srihash="$(nix hash to-sri --type sha256 "$sha256sum")"

`nix hash to-sri` has been deprecated since Nix 2.20
```suggestion
    srihash="$(nix hash convert --hash-algo sha256 "$sha256sum")"
```
