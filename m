From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch code-cursor to remove double window header
Date: Wed, 19 Mar 2025 15:18:21 +0000
Message-ID: <348282.c2737037277@nixpkgs.nixlore.dev>
In-Reply-To: <348282@nixpkgs.nixlore.dev>
References: <348282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348282#issuecomment-2737037277
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fix `code-cursor` on NixOS this way:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      code-cursor = (
        let
          appimageContents = prev.appimageTools.extractType2 {
            inherit (prev.code-cursor) version pname;
            src = prev.code-cursor.sources.${config.nixpkgs.hostPlatform.system};
            postExtract = ''
              find $out -type f -name '*.js' \
                -exec grep -l ,minHeight {} \; \
                -exec sed -i 's/,minHeight/,frame:false,minHeight/g' {} \;
            '';
          };
        in
        prev.appimageTools.wrapAppImage {
          inherit (prev.code-cursor) pname version;
          src = appimageContents;

          nativeBuildInputs = [ prev.makeWrapper ];

          extraInstallCommands = ''
            mkdir -p $out/share/cursor $out/share/applications/
            cp -a ${appimageContents}/locales $out/share/cursor
            cp -a ${appimageContents}/usr/share/icons $out/share/
            install -Dm 644 ${appimageContents}/cursor.desktop -t $out/share/applications/

            substituteInPlace $out/share/applications/cursor.desktop --replace-fail "AppRun" "cursor"

            wrapProgram $out/bin/cursor \
              --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
          '';

          passthru = prev.code-cursor.passthru;
        }
      );
    })
  ];
```
