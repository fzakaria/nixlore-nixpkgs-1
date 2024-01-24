From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Wed, 24 Jan 2024 20:10:29 +0000
Message-ID: <278605.rc1465484275@nixpkgs.nixlore.dev>
In-Reply-To: <278605.rc1464685549@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev> <278605.rc1464685549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#discussion_r1465484275
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
> @@ -113,7 +113,7 @@ buildDotnetModule rec {
>      install -D ../misc/Logo.svg $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
>  
>      substituteInPlace $out/share/applications/Ryujinx.desktop \
> -      --replace "Ryujinx %f" "$out/bin/Ryujinx %f"
> +      --replace "Ryujinx.sh %f" "$out/bin/Ryujinx %f"

Uhm, I guess that a better script would be:
```
if [ -f "$SCRIPT_DIR/Ryujinx.Headless.SDL2" ]; then
    RYUJINX_BIN="Ryujinx.Headless.SDL2"
fi

if [ -f "$SCRIPT_DIR/Ryujinx.Ava" ]; then
    RYUJINX_BIN="Ryujinx.Ava"
fi

if [ -f "$SCRIPT_DIR/Ryujinx" ]; then
    RYUJINX_BIN="Ryujinx"
fi

# Something to handle the case where none of the three exist
```

Maybe that could be proposed upstream, so that we don't need to patch it ourselves?
