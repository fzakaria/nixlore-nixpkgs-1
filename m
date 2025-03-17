From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootil: fix build with gcc 14
Date: Mon, 17 Mar 2025 19:35:28 +0000
Message-ID: <388680.rc1999486169@nixpkgs.nixlore.dev>
In-Reply-To: <388680.rc1987676217@nixpkgs.nixlore.dev>
References: <388680@nixpkgs.nixlore.dev> <388680.rc1987676217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388680#discussion_r1999486169
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootil/package.nix b/pkgs/by-name/bo/bootil/package.nix
> @@ -19,9 +19,14 @@ stdenv.mkDerivation {
> [...]
>      substituteInPlace projects/bootil.lua \
> -      --replace 'targetdir ( "../lib/" .. os.get() .. "/" .. _ACTION )' 'targetdir ( ".." )'
> +      --replace-fail 'targetdir ( "../lib/" .. os.get() .. "/" .. _ACTION )' 'targetdir ( ".." )'
> +
> +    # fix compilation wtih gcc 14 by inserting missing headers
> +    sed -i "1i #include <stddef.h>" src/3rdParty/zlib/gzguts.h
> +    sed -i "1i #include <string.h>" src/3rdParty/zlib/gzguts.h
> +    sed -i "1i #include <unistd.h>" src/3rdParty/zlib/gzguts.h

The derivation is providing a statically-linked archived, so I'm not sure
```
  installPhase = ''
    install -D libbootil_static.a $out/lib/libbootil_static.a
    cp -r include $out
  '';
```
