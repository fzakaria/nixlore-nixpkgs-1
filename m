From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Thu, 16 Jan 2025 17:26:00 +0000
Message-ID: <374312.rc1918934025@nixpkgs.nixlore.dev>
In-Reply-To: <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1918934025
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    # Copy and patch helper scripts
> +    for HELPER_SCRIPT in ${./helpers}/*; do
> +      HELPER_SCRIPT_NAME="$(basename "$HELPER_SCRIPT")"
> +      cp "$HELPER_SCRIPT" "$HOARDER_LIB_PATH/"
> +      substituteInPlace "$HOARDER_LIB_PATH/$HELPER_SCRIPT_NAME" \
> +        --replace "HOARDER_LIB_PATH=" "HOARDER_LIB_PATH=$HOARDER_LIB_PATH" \
> +        --replace "RELEASE=" "RELEASE=${version}" \
> +        --replace "NODEJS=" "NODEJS=${nodejs}"

```suggestion
        --replace-warn "HOARDER_LIB_PATH=" "HOARDER_LIB_PATH=$HOARDER_LIB_PATH" \
        --replace-warn "RELEASE=" "RELEASE=${version}" \
        --replace-warn "NODEJS=" "NODEJS=${nodejs}"
```
