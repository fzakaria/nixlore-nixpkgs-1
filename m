From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eduke32: migrate to pkgs/by-name, format with nixfmt-rfc-style, 0-unstable-2024-02-17 -> 0-unstable-2024-07-26, add ion fury and fix wrappers
Date: Wed, 22 May 2024 11:17:57 +0000
Message-ID: <311494.rc1609771304@nixpkgs.nixlore.dev>
In-Reply-To: <311494.patch.b0887160e48a@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev> <311494.patch.b0887160e48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494#discussion_r1609771304
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -112,48 +124,71 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +      makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
> +        --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
> +        --add-flags '-j "$EDUKE32_DATA_DIR"' \
> +        --add-flags '-gamegrp DUKE3D.GRP'
> +      makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
> +        --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
> +        --add-flags '-j"$EDUKE32_DATA_DIR"' \
> +        --add-flags '-gSW.GRP'

```suggestion
        --add-flags '-j "$EDUKE32_DATA_DIR"' \
        --add-flags '-g SW.GRP'
```

Style inconsistency compared to other wrappers
