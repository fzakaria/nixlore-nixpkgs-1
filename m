From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add darwin support
Date: Mon, 13 Nov 2023 18:20:59 +0000
Message-ID: <267141.rc1391503219@nixpkgs.nixlore.dev>
In-Reply-To: <267141.patch.e680a2542810@nixpkgs.nixlore.dev>
References: <267141@nixpkgs.nixlore.dev> <267141.patch.e680a2542810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267141#discussion_r1391503219
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
> @@ -29,6 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> +  preFixup = lib.optionalString stdenv.isDarwin ''
> +    mkdir -p "$out/Applications"
> +    OUT_APP="$out/Applications/texstudio.app"
> +    cp -r "$out/bin/texstudio.app" "$OUT_APP"

Why not mv? Also, that variable seems pretty unnecessary.

```suggestion
    mv "$out/bin/texstudio.app" "$out/Applications"
```
