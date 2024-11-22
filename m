From: "nimish-ks" <nimish-ks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 08:49:39 +0000
Message-ID: <357946.rc1853521013@nixpkgs.nixlore.dev>
In-Reply-To: <357946.rc1853453275@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.rc1853453275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853521013
X-GitHub-Login: nimish-ks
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

Tried using convert. It was returning an error:
```
copying path '/nix/store/xcind1c9z66qg6g8xvj8ckz8dnp6r80q-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/q6afjcz9h6ybcrai8w4z4k6ld7yqi9nd-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/61h5fgmxl3biljwbhxvr55qkxsp44yla-stdenv-linux' from 'https://cache.nixos.org'...
Latest Phase CLI release: 1.18.6
error: 'convert' is not a recognised command
```

Please advise if I need to change something else.
