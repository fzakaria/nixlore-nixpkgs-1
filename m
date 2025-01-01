From: "ShadowSeick" <ShadowSeick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odin lang raylib is broken
Date: Wed, 01 Jan 2025 12:44:12 +0000
Message-ID: <348498.c2566994014@nixpkgs.nixlore.dev>
In-Reply-To: <348498@nixpkgs.nixlore.dev>
References: <348498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348498#issuecomment-2566994014
X-GitHub-Login: ShadowSeick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem is that Odin uses built-in libraries for vendor libs, and they probably use glfw from `/usr/lib` or `/lib` or whatever, not `/nix/store`

It seems that you are totally correct @oworope . I have managed to make it work by exporting the library paths it needs to search it
`export LD_LIBRARY_PATH=${pkgs.xorg.libX11}/lib:${pkgs.xorg.libXrandr}/lib:${pkgs.xorg.libXinerama}/lib:${pkgs.xorg.libXcursor}/lib:${pkgs.xorg.libXi}/lib:${pkgs.raylib}/lib:${pkgs.mesa}/lib:${pkgs.libglvnd}/lib:$LD_LIBRARY_PATH`

In my case I use it as a whole nix env shell
```bash
pkgs.mkShell
        {
          nativeBuildInputs = with pkgs; [
            gcc
            odin
            raylib
            glfw
            xorg.libX11
            xorg.libXrandr
            xorg.libXinerama
            xorg.libXcursor
            xorg.libXi
            xorg.xeyes
            mesa
            libglvnd
          ];

          shellHook = ''
            export LD_LIBRARY_PATH=${pkgs.xorg.libX11}/lib:${pkgs.xorg.libXrandr}/lib:${pkgs.xorg.libXinerama}/lib:${pkgs.xorg.libXcursor}/lib:${pkgs.xorg.libXi}/lib:${pkgs.raylib}/lib:${pkgs.mesa}/lib:${pkgs.libglvnd}/lib:$LD_LIBRARY_PATH
            export LIBGL_ALWAYS_SOFTWARE=1
            export DISPLAY=:0
            export XDG_SESSION_TYPE=x11
            export GDK_BACKEND=wayland
            export SDL_VIDEODRIVER=wayland
            echo "Odin environment running"
          '';
        };
