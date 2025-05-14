From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Wed, 14 May 2025 21:55:30 +0000
Message-ID: <407120.rc2089811957@nixpkgs.nixlore.dev>
In-Reply-To: <407120.r2841601021@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.r2841601021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2089811957
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/linux.nix b/pkgs/by-name/fr/freelens/linux.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  extraInstallCommands = ''
> +    wrapProgram $out/bin/${pname} --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';

Lets make sure to have an fixed-output derivation (FOV)
```suggestion
  extraInstallCommands = ''
    wrapProgram $out/bin/freelens --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
    install -m 444 -D ${appimageContents}/freelens.desktop $out/share/applications/freelens.desktop
    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/freelens.png $out/share/icons/hicolor/512x512/apps/freelens.png
    substituteInPlace $out/share/applications/freelens.desktop --replace 'Exec=AppRun' 'Exec=freelens'
  '';
```
