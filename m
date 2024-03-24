From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: chromium-gost
Date: Sun, 24 Mar 2024 12:54:00 +0000
Message-ID: <298621.c2016800468@nixpkgs.nixlore.dev>
In-Reply-To: <298621@nixpkgs.nixlore.dev>
References: <298621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298621#issuecomment-2016800468
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Пока реализовал оверлеем
```
  nixpkgs.overlays = [ 
      (
        final: prev: {
          cryptopro-browser = prev.yandex-browser.overrideAttrs (_: rec {
            version = "123.0.6312.58";
            pname = "cryptopro-browser";
            app = "";
            src = prev.fetchurl {
              url = "https://github.com/deemru/Chromium-Gost/releases/download/${version}/chromium-gost-${version}-linux-amd64.deb";
              hash = "sha256-BEiFP49kVJPUMbEArUAPQeWu+wpH5c6yzs5kl2XExKQ=";
            };
            unpackPhase = ''
              mkdir $TMP/cryptopro/ $out/bin/ -p
              ar vx $src
              tar --no-overwrite-dir -xvf data.tar.xz -C $TMP/cryptopro/
            '';
            installPhase = ''
              cp $TMP/cryptopro/{usr/share,opt} $out/ -R
              cp $out/share/applications/yandex-browser.desktop $out/share/applications/${pname}.desktop || true
              rm -f $out/share/applications/yandex-browser.desktop
              ln -sfn $out/opt/chromium-gost/chromium-gost $out/bin/${pname}
            '';
              # substituteInPlace $out/share/applications/${pname}.desktop --replace /usr/ $out/
              # substituteInPlace $out/share/menu/yandex-browser.menu --replace /opt/ $out/opt/
              # substituteInPlace $out/share/gnome-control-center/default-apps/yandex-browser.xml --replace /opt/ $out/opt/
              # ln -sf ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so $out/opt/cryptopro/browser/libffmpeg.so

          });
        }
      )
    ];
```
its work... but inconvenient - not correct .desktop ~~and no in PATH...~~
