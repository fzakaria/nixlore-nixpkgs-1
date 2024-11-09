From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Sat, 09 Nov 2024 00:18:28 +0000
Message-ID: <354332.c2465930836@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2465930836
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone wrote this.

> 作者：astrojhgu
链接：https://www.zhihu.com/question/3360014967/answer/26535041734
来源：知乎
著作权归作者所有。商业转载请联系作者获得授权，非商业转载请注明出处。

```nix
{ makeWrapper, xorg, gcc, fontconfig, libxml2, stdenv, lib, dpkg
, autoPatchelfHook, qt5, libGL, libsForQt5, zlib, nss, nspr, bzip2, libxkbcommon
, glib, dbus, atk, mesa, libdrm, expat, pango, cairo, alsa-lib }:
let
  libPath = lib.makeLibraryPath ([
    pango.out
    xorg.libxcb
    xorg.libXcomposite
    xorg.libXrender
    xorg.libXrandr
    xorg.xcbutilwm.out
    xorg.xcbutilimage.out
    xorg.xcbutilrenderutil.out
    xorg.xcbutilkeysyms.out
    xorg.libX11.out
    xorg.libXdamage.out
    xorg.libXext.out
    xorg.libXfixes.out
    mesa.out
    libGL.out
    alsa-lib.out
    libdrm.out
    cairo.out
    expat.out
    fontconfig.lib
    dbus.lib
    nss.out
    nspr.out
    bzip2.out
    zlib.out
    libxkbcommon.out
    glib
    atk.out
    (lib.getLib gcc.cc)
  ]);

in stdenv.mkDerivation {
  name = "wechat";
  pname = "wechat";
  version = "4.0";
  outputs = [ "out" ];

  src = /etc/nixos/pkgs/wechat/WeChatLinux_x86_64.deb;

  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

  buildInputs = [
    dpkg
    xorg.libX11.out
    xorg.libXScrnSaver
    xorg.libXft.out
    (lib.getLib gcc.cc)
    fontconfig.lib
    libxml2.out
  ];

  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];

  unpackPhage = ''
    dpkg -x $src ./wechat
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out $out/bin
    cp -r ./* $out/
    runHook postInstall
  '';

  fixupPhase = ''
        	
            #patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
            patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
              --set-rpath $out/opt/wechat:${libPath} $out/opt/wechat/wechat

    	  makeWrapper $out/opt/wechat/wechat $out/bin/wechat --prefix LD_LIBRARY_PATH : $out/opt/wechat:${libPath}
              
  '';
}
```
