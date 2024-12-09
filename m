From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Mon, 09 Dec 2024 10:22:36 +0000
Message-ID: <363152.c2527511261@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2527511261
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wrapper works:

```
{ pkgs, extraModules ? []}:
let 
  blender = pkgs.blender;
  makeWrapper = pkgs.makeWrapper;
  mkDerivation = pkgs.stdenv.mkDerivation;
in
mkDerivation (finalAttrs: {
  pname = blender.pname;
  src = blender;
  inherit (blender) version meta ;
  nativeBuildInputs = [ blender.pythonPackages.wrapPython makeWrapper ];
  installPhase = ''
    mkdir $out/{share/applications,bin} -p
    sed 's/Exec=blender/Exec=${finalAttrs.finalPackage.pname}/g' $src/share/applications/blender.desktop > $out/share/applications/${finalAttrs.finalPackage.pname}.desktop
    cp -r $src/share/blender $out/share
    cp -r $src/share/doc $out/share
    cp -r $src/share/icons $out/share

    buildPythonPath "$pythonPath"

    makeWrapper ${blender}/bin/blender $out/bin/${finalAttrs.finalPackage.pname} \
      --prefix PATH : $program_PATH \
      --prefix PYTHONPATH : $program_PYTHONPATH
  '';
  pythonPath = extraModules;
})
```

But this does not make me happy. It looks ugly. 

In home manager I have overwritten withPackages to use the above.

```
  blender = let
    self = pkgs.blender.overrideAttrs (final: prev: {
      passthru = prev.passthru // {
        withPackages = f:
          (pkgs.callPackage ./patches/blender-wrapper.nix { }).override {
            blender = self.override { cudaSupport = true; };
            extraModules = (f final.passthru.pythonPackages);
          };
      };
    });
  in self;
```

I can now use: 

```
(blender.withPackages (p:
  with p; [
    diffusers # for ML
    invisible-watermark # for ML
    transformers # for ML
    accelerate # for ML
    huggingface-hub # for ML
    torch # for ML
    pytorch-lightning # for ML
    tensorboard # for ML
    # omegaconf # I dont know why I need this and why this needs OpenJDK
    scipy # for ML
    opencolorio # for ML
    matplotlib # for ML

   setuptools # for extension setup
   pip # for extension setup
  ]))
```

With that I got dream textures working with Blender in NixOS
