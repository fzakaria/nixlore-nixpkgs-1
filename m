From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Mon, 17 Feb 2025 12:44:17 +0000
Message-ID: <382742.c2663014667@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2663014667
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this same bug. It seems that applet-window-buttons6 is expecting a package name with kdecorations2 but Nix is providing that package with name kdecorations. So I've tried to make an overlay to patch CMakesList.txt:

```
   nixpkgs = {
    overlays = [
      (final: prev: {
        kdePackages.applet-window-buttons6 = prev.kdePackages.applet-window-buttons6.override {
            nativeBuildInputs = [
              prev.sed
              prev.cmake
              prev.extra-cmake-modules
            ];
            buildInputs = ''
              sed -i 's/KDECORATION2/KDECORATION/g' CMakeLists.txt
              sed -i 's/KDecoration2/KDecoration/g' CMakeLists.txt

              make
            '';
        };
      })
    ];
  };
```

But then the error changes to:

```
 … while evaluating definitions from `/nix/store/2ycv5n1glmv9qbs6cn7a6glgyi05j69v-source/nixos/modules/services/desktop-managers/plasma6.nix':
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: attribute 'kwallet' missing
┃        at /nix/store/2ycv5n1glmv9qbs6cn7a6glgyi05j69v-source/nixos/modules/services/desktop-managers/plasma6.nix:288:7:
┃           287|     xdg.portal.extraPortals = [
┃           288|       kdePackages.kwallet
┃              |       ^
┃           289|       kdePackages.xdg-desktop-portal-kde
```

I'm stuck at this point...
