From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] craftos-pc: add update script, use regular buildPhase, install headers into $dev
Date: Mon, 14 Oct 2024 06:07:03 +0000
Message-ID: <348367.c2410087799@nixpkgs.nixlore.dev>
In-Reply-To: <348367@nixpkgs.nixlore.dev>
References: <348367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348367#issuecomment-2410087799
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this as a draft for now, as I'm not sure I'm installing the headers correctly.

I got here:

```nix
{
  stdenv,
  fetchFromGitHub,
  craftos-pc,
  SDL2,
  SDL_mixer,
  discord-gamesdk,
}:
let
  inherit (stdenv.hostPlatform.extensions) sharedLibrary;
  defaultSrc = fetchFromGitHub {
    owner = "MCJack123";
    repo = "craftos2-plugins";
    rev = "c623e9d2054a4e77835327536a46440c6f62735c";
    hash = "sha256-gKei1DrK9ULFR2vdr7osO+0RHf2ADw8T0YeJx4/ZkjQ=";
  };
  defaultVersion = "0-unstable-2022-12-04";
  defaultBuildInputs = [ craftos-pc SDL2 ];
  mkPlugin = { pluginName, ... }@args: stdenv.mkDerivation {
    pname = "craftos-pc-plugin-${pluginName}";
    version = defaultVersion;
    src = defaultSrc;
    buildInputs = defaultBuildInputs;
    configureFlags = [
      "CXXFLAGS=-I${craftos-pc.dev}/include/CraftOS-PC"
      "LDFLAGS=-L${craftos-pc}/lib"
    ];
    buildFlags = [ "${pluginName}.${sharedLibrary}" ];
    installPhase = ''
      runHook preInstall
      mkdir -p "$out/share/craftos/plugins"
      mv ${pluginName}.${sharedLibrary} "$out/share/craftos/plugins"
      runHook postInstall
    '';
  } // args;
in
{
  ccemux = mkPlugin { pluginName = "ccemux"; };
  computronics-tape = mkPlugin { pluginName = "computronics-tape"; };
  discord = mkPlugin { pluginName = "discord"; buildInputs = [ craftos-pc discord-gamesdk ]; };
  glasses = mkPlugin { pluginName = "glasses"; };
  joystick = mkPlugin { pluginName = "joystick"; };
  periphemu_lua = mkPlugin { pluginName = "periphemu_lua"; };
  sound = mkPlugin { pluginName = "sound"; buildInputs = [ craftos-pc SDL_mixer ]; };
}
```

Unfortunately, it fails with this error in `configurePhase`:
```
checking for CraftOS-PC.hpp... no
configure: error: Could not find CraftOS-PC header.
error: builder for '/nix/store/84b5k0g55li22wknf3bq4yi88ylf4ykn-craftos-pc-plugin-joystick-0-unstable-2022-12-04.drv' failed with exit code 1
```
