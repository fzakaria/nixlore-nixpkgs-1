From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Wed, 23 Jul 2025 03:01:50 +0000
Message-ID: <408590.c3105503519@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#issuecomment-3105503519
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @EinEtw4s @pilz0,

Can you describe how you're reaching the import error in https://github.com/NixOS/nixpkgs/pull/408590#issuecomment-2969370882?

I'm using the following flake to test importing each python package without issue:
```nix
{
  inputs = {
    nixpkgs.url = "github:iofq/nixpkgs/init_katrain";
  };

  outputs = {
    self,
    nixpkgs,
  }: {
    devShells.x86_64-linux.default = let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
    in
      pkgs.mkShell {
        packages = [
          pkgs.katrain
          (
            pkgs.python3.withPackages
            (ps:
              with ps; [
                kivymd
                asyncgui
                asynckivy
                ffpyplayer
              ])
          )
        ];
      };
  };
}
```
```bash
iofq@nix ~/d/nixreview> nix develop --command python -c "import asyncgui,asynckivy,kivymd,ffpyplayer"
[INFO   ] [Kivy        ] v2.3.1
[INFO   ] [Kivy        ] Installed at "/nix/store/a0y8hih1b2c2n0jpy7agk3kxrbfdikgk-python3.13-kivy-2.3.1/lib/python3.13/site-packages/
kivy/__init__.py"
[INFO   ] [Python      ] v3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0]
[INFO   ] [Python      ] Interpreter at "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python"
[INFO   ] [Logger      ] Purge log fired. Processing...
[INFO   ] [Logger      ] Purge finished!
[INFO   ] [Image       ] Providers: img_tex, img_dds, img_sdl2, img_pil (img_ffpyplayer ignored)
[INFO   ] [Factory     ] 195 symbols loaded
[INFO   ] [Window      ] Provider: sdl2
[INFO   ] [GL          ] Using the "OpenGL" graphics system
[INFO   ] [GL          ] Backend used <sdl2>
[INFO   ] [GL          ] OpenGL version <b'4.6 (Compatibility Profile) Mesa 25.1.1'>
[INFO   ] [GL          ] OpenGL vendor <b'AMD'>
[INFO   ] [GL          ] OpenGL renderer <b'AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.63, 6.15.0)'>
[INFO   ] [GL          ] OpenGL parsed version: 4, 6
[INFO   ] [GL          ] Shading version <b'4.60'>
[INFO   ] [GL          ] Texture max size <16384>
[INFO   ] [GL          ] Texture max units <32>
[INFO   ] [Window      ] auto add sdl2 input provider
[INFO   ] [Window      ] virtual keyboard not allowed, single mode, not docked
[INFO   ] [KivyMD      ] v0.104.1
```
