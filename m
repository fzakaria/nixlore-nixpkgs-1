From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 02 Feb 2026 20:15:44 +0000
Message-ID: <342570.c3837311562@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3837311562
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Quick download, then `appimage-run`, and indeed, duckstation just crashed at game start.
>
> [@VeilSilence](https://github.com/VeilSilence) [Try this](https://nixos.org/manual/nixos/unstable/#sec-custom-packages-prebuilt)

Alas, same error.
Tried to package like this:
Details
```
{
  appimageTools,
  fetchurl,
  pkgs,
}: let
  pname = "duckstation";
  version = "0.1-10693";

  src = fetchurl {
    url = "https://github.com/stenzek/duckstation/releases/download/v${version}/DuckStation-x64-SSE2.AppImage";
    hash = "sha256-ekFdfUTNt7PTry+lgj/UDu+GEO2CzBJqXBMyWOrGcAg=";
  };
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraPkgs = pkgs:
      with pkgs; [
        vulkan-loader
        libxcb-cursor
      ];
  }
```
Now I have this error:
```
/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/lib/qt-6/plugins/platforms/../../../libQt6WaylandClient.so.6: undefined symbol: _ZTI28QBasicPlatformVulkanInstance, version Qt_6_PRIVATE_API"
```
So, from my limited knowledge and understanding, patching is required indeed..
