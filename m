From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 13:38:59 +0000
Message-ID: <390208.rc1998753941@nixpkgs.nixlore.dev>
In-Reply-To: <390208.patch.5fe07e658060@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.patch.5fe07e658060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1998753941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
> @@ -144,19 +145,31 @@ stdenv.mkDerivation rec {
>        mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
>        mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
>        mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
> -      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'dolphin-emu' 'dolphin-emu-primehack'
> -      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'Dolphin Emulator' 'PrimeHack'
> +      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace-fail 'dolphin-emu' 'dolphin-emu-primehack'
> +      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace-fail 'Dolphin Emulator' 'PrimeHack'

```suggestion
      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop \
        --replace-fail 'dolphin-emu' 'dolphin-emu-primehack' \
        --replace-fail 'Dolphin Emulator' 'PrimeHack'
```
