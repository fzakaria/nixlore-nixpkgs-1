From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Sat, 03 Aug 2024 23:11:18 +0000
Message-ID: <325220.c2267187076@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2267187076
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried pinning pytohn to 3.11, but then it conflicts with `kicad-base` which comes from `kicad`. `nix build` prints bunch of suggestion on what to do when there are conflicting versions of python. The correct one seemed to me to use the `makeWrapperArgs` and expose kikit as a binary. But then I get the wxpython error (not being compatible with python3.12). So I tried to force kicad to use python3.12, but nothing came out of it. I still get the same error. I don't know why it uses python3.12. Here are my changes, if anyone could point me to the right direction: https://github.com/NixOS/nixpkgs/compare/master...matusf:nixpkgs:325220-patch

 `$ nix build -L .#kikit --show-trace`
```
warning: Git tree '/home/matus/code/nixos/nixpkgs' is dirty
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'kikit-1.5.0'
         whose name attribute is located at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'makeWrapperArgs' of derivation 'kikit-1.5.0'

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/pkgs/by-name/ki/kikit/default.nix:60:3:

           59|
           60|   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ kicad_ ] }" ];
             |   ^
           61|

       … from call site

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/pkgs/by-name/ki/kikit/default.nix:60:42:

           59|
           60|   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ kicad_ ] }" ];
             |                                          ^
           61|

       … while calling 'makeSearchPathOutput'

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/lib/strings.nix:510:5:

          509|     subDir:
          510|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          511|

       … from call site

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/lib/strings.nix:510:11:

          509|     subDir:
          510|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          511|

       … while calling 'makeSearchPath'

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/lib/strings.nix:468:5:

          467|     subDir:
          468|     paths:
             |     ^
          469|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … while calling anonymous lambda

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/lib/strings.nix:469:32:

          468|     paths:
          469|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                ^
          470|

       … while evaluating derivation 'kicad-base-8.0.4'
         whose name attribute is located at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'buildInputs' of derivation 'kicad-base-8.0.4'

         at /nix/store/5jyrnb614lgma1x1hzawgrdafcdzjkj7-source/pkgs/stdenv/generic/make-derivation.nix:381:7:

          380|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          381|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          382|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: wxpython-4.2.1 not supported for interpreter python3.12
```
