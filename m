From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw: custom build of OpenSceneGraph is missing `osgdb_dae.so`
Date: Wed, 24 Jul 2024 16:49:35 +0000
Message-ID: <326874.c2248479985@nixpkgs.nixlore.dev>
In-Reply-To: <326874@nixpkgs.nixlore.dev>
References: <326874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326874#issuecomment-2248479985
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s indeed an issue I planned to fix when 0.49 came. I’ll probably fix it sooner, given there’s demand for it, but I have a patched OpenMW (I haven’t used since a few month) in my home-manager config. I’ll paste the relevant part if someone want to make a PR before (otherwise, I’ll try to do it in the coming days, but I’ll go to vacation soon, and I have another project I want to finish first).

```nix
  collada-dom = pkgs.stdenv.mkDerivation {
    pname = "collada-dom";
    version = "master";

    src = pkgs.fetchFromGitHub {
      owner = "rdiankov";
      repo = "collada-dom";
      rev = "c1e20b7d6ff806237030fe82f126cb86d661f063";
      sha256 = "A1ne/D6S0shwCzb9spd1MoSt/238HWA8dvgd+DC9cXc=";
    };

    /*src = pkgs.fetchurl {
      url = "mirror://sourceforge/collada-dom/Collada%20DOM/Collada%20DOM%202.2/Collada%20DOM%202.2.zip";
      name = "collada-dom-2.2.0.zip";
      sha256 = "sha256-Vr0gw5eHeA55Zko7X49hwAKAoXdS2PHzvGGR6oqg26Y=";
    };

    prePatch = ''
      cp Makefile.linux Makefile
      make os=linux project=minizip
    '';

    makeFlags = [
      "os=linux"
      "project=dom"
      "-C" "dom"
    ];*/

    postInstall = ''
      chmod +w -R $out
      mv $out/include/*/* $out/include
    '';

    nativeBuildInputs = [ pkgs.cmake ];

    buildInputs = [
      pkgs.boost
      pkgs.libxml2
      pkgs.minizip
      pkgs.readline
    ];
  };
```

```nix
(
      pkgs.openmw.overrideAttrs (
        old: {
          src = pkgs.fetchFromGitHub {
            owner = "OpenMW";
            repo = "openmw";
            rev = "5b2543526070f4c6d615017984cbef5cb529140e";
            sha256 = "sha256-81wMz4yqcRK0FV96lXHOtRo3B2EsK82lPz16FEkr4a4=";
          };
          name = "openmw-custom";
          patches = [];
          
          buildInputs = (builtins.map (x: /*if (x.pname or "") == "bullet" then
            bullet_openmw
          else*/ if (x.pname or "") == "openscenegraph" then
            pkgs.openscenegraph.overrideAttrs (old: {
              COLLADA_DIR = collada-dom;
              buildInputs = (old.buildInputs or []) ++ [ pkgs.boost ];

              src = pkgs.fetchFromGitHub {
                owner = "OpenMW";
                repo = "osg";
                rev = "673f30ad3820faf2a5e901ffe403b5246b8918fe";
                sha256 = "sha256-DWekDXHKnqJczsQZNTG/RLyNZ8DAOa6Ax7TPSQOpcrg=";
              };
            })
          else if (x.pname or "") == "mygui" then
            x.overrideAttrs (old: rec {
              pname = "mygui";
              version = "3.4.3";

              src = pkgs.fetchFromGitHub {
                owner = "MyGUI";
                repo = "mygui";
                rev = "MyGUI${version}";
                sha256 = "sha256-qif9trHgtWpYiDVXY3cjRsXypjjjgStX8tSWCnXhXlk=";
              };

              cmakeFlags = old.cmakeFlags ++ [
                "-DMYGUI_DONT_USE_OBSOLETE=ON"
              ];

              patches = [];
            })
          else
            x
          ) old.buildInputs) ++ [ collada-dom pkgs.libsForQt5.qt5.qttools ];
          postPatch = ''
            				substituteInPlace components/nif/niffile.cpp \
            					--replace "NIFFile::sLoadUnsupportedFiles = false;" "NIFFile::sLoadUnsupportedFiles = true;"
            			'';

          #cmakeFlags = (old.cmakeFlags or []) ++ [ "-DOPENMW_USE_SYSTEM_RECASTNAVIGATION=1" ];
        }
      )
    )
```
