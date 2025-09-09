From: "simojo" <simojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Tue, 09 Sep 2025 18:45:23 +0000
Message-ID: <347150.c3271882103@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-3271882103
X-GitHub-Login: simojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [KiCad's nixpkgs source](https://github.com/NixOS/nixpkgs/blob/c31898adf5a8ed202ce5bea9f347b1c6871f32d1/pkgs/applications/science/electronics/kicad/default.nix#L159), four derivations are created: `footprints`, `packages3d`, `symbols`, and `templates`. When I use KiCad in a dev shell, I copy the values from those directories into my home directory and change their permissions. I also leverage KiCad's reading of environment variables to set `$KICAD8_3DMODEL_DIR`, `$KICAD8_FOOTPRINT_DIR`, `$KICAD8_SYMBOL_DIR`, and `$KICAD8_TEMPLATE_DIR` to be the locations where I dumped the files from the store. Lastly, I copied over `sym-lib-table` and `fp-lib-table` into `$KICAD8_TEMPLATE_DIR` so that, when starting a new project, KiCad would find the default global library paths. It seems like a step in the right direction, and it could be modified to be more declarative. For now, it suffices for me.

Even though I'm referencing an outdated version of nixpkgs, I believe this may still be helpful.

```nix
# flake.nix
{
  description = "KiCad";

  inputs = {
    # use nixos-unstable-2024-10-09
    nixpkgs.url = "github:NixOS/nixpkgs/c31898adf5a8ed202ce5bea9f347b1c6871f32d1";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.x86_64-linux = {
      default = pkgs.mkShell {
        buildInputs = with pkgs; [
          kicad
        ];
        # see https://github.com/NixOS/nixpkgs/blob/c31898adf5a8ed202ce5bea9f347b1c6871f32d1/pkgs/applications/science/electronics/kicad/default.nix#L159
        shellHook = with pkgs.kicad.passthru.libraries; let
          src-footprints = "${footprints}/share/kicad/footprints";
          src-packages3d = "${packages3d}/share/kicad/3dmodels";
          src-symbols = "${symbols}/share/kicad/symbols";
          src-templates = "${templates}/share/kicad/template";
          sym-lib-table = "${symbols}/share/kicad/template/sym-lib-table";
          fp-lib-table = "${footprints}/share/kicad/template/fp-lib-table";
        in ''
        echo ${symbols}
        echo ${footprints}
        export KICAD8_3DMODEL_DIR=~/kicad/3dmodels/
        export KICAD8_FOOTPRINT_DIR=~/kicad/footprints
        export KICAD8_SYMBOL_DIR=~/kicad/symbols
        export KICAD8_TEMPLATE_DIR=~/kicad/template
        mkdir -p ~/kicad
        mkdir -p $KICAD8_3DMODEL_DIR
        mkdir -p $KICAD8_FOOTPRINT_DIR
        mkdir -p $KICAD8_SYMBOL_DIR
        mkdir -p $KICAD8_TEMPLATE_DIR

        cp -r ${src-footprints}/* $KICAD8_FOOTPRINT_DIR
        cp -r ${src-packages3d}/* $KICAD8_3DMODEL_DIR
        cp -r ${src-symbols}/* $KICAD8_SYMBOL_DIR
        cp -r ${src-templates}/* $KICAD8_TEMPLATE_DIR

        cp ${sym-lib-table} $KICAD8_TEMPLATE_DIR
        cp ${fp-lib-table} $KICAD8_TEMPLATE_DIR

        find ~/kicad -type d -exec chmod 755 {} +
        find ~/kicad -type f -exec chmod 644 {} +
        '';
      };
    };
  };
}
```
