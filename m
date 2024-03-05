From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Tue, 05 Mar 2024 14:48:13 +0000
Message-ID: <284085.c1978942217@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1978942217
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OEvgeny I can confirm that GPU acceleration is __unavailable__. I'm also on a Gnome / Wayland session.

I tested a custom nix script I made that installs thorium through its .appimage and there it's working:
![image](https://github.com/NixOS/nixpkgs/assets/11982322/d08a00ea-098c-4fc2-b94b-a14c6291f87b)

Here's my test script:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  thoriumVersion = "121.0.6167.204";
  thoriumSrc = {
    x86_64-linux = "https://github.com/Alex313031/thorium/releases/download/M${thoriumVersion}/Thorium_Browser_${thoriumVersion}_SSE3.AppImage";
    aarch64-linux = "https://github.com/Alex313031/Thorium-Raspi/releases/download/M${thoriumVersion}/Thorium_Browser_${thoriumVersion}_arm64.AppImage";
  };
  
  makeThorium = system: let
    name = "thorium";
    version = thoriumVersion;
    src = pkgs.fetchurl {
      url = thoriumSrc.${system};
      sha256 = "1be67ce70edded84ffd37b6a707d553091a87a7a1e81cb6d6f1cf7f2ed0959c2";
    };
    appimageContents = pkgs.appimageTools.extractType2 { inherit name src; };
  in pkgs.appimageTools.wrapType2 {
    inherit name version src;
    extraInstallCommands = ''
      install -Dm444 ${appimageContents}/thorium-browser.desktop $out/share/applications/thorium-browser.desktop
      install -Dm444 ${appimageContents}/thorium.png $out/share/icons/hicolor/512x512/apps/thorium.png
    '';
  };
in
{
  thorium_x86_64-linux = makeThorium "x86_64-linux";
  thorium_aarch64-linux = makeThorium "aarch64-linux";
}
```
note: the script installs version 121 but with version 120 the result is the same on my end.
