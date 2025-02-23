From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.6 -> 0.3.11
Date: Sun, 23 Feb 2025 07:57:52 +0000
Message-ID: <383546.c2676691084@nixpkgs.nixlore.dev>
In-Reply-To: <383546@nixpkgs.nixlore.dev>
References: <383546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383546#issuecomment-2676691084
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it's slightly more complicated, need to `patchelf` lms; appending these to `extraInstallCommands` does it:
```nix
      # lms cli tool
      install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/

      ${final.patchelf}/bin/patchelf --set-interpreter "${final.stdenv.cc.bintools.dynamicLinker}" \
      --set-rpath "${final.stdenv.cc.cc.lib}/lib:${final.stdenv.cc.cc.lib}/lib64:$out/lib:${final.lib.makeLibraryPath [final.stdenv.cc.cc.lib]}" $out/bin/lms
```

Here's the full overlay:
```nix
(final: prev: {
  lmstudio = let
    version = "0.3.10";
    rev = "6";
    pname = "lmstudio";
    
    src = final.fetchurl {
      url = "https://installers.lmstudio.ai/linux/x64/${version}-${rev}/LM-Studio-${version}-${rev}-x64.AppImage";
      hash = "sha256-sAGU20gaDaFo5jvuCcN4tkVTlqvuXVCqvrHyl3yg384=";
    };
    appimageContents = final.appimageTools.extractType2 { inherit pname version src; };
  in final.appimageTools.wrapType2 {
    inherit pname version src;

    extraPkgs = pkgs: with pkgs; [
      ocl-icd
    ];

    extraInstallCommands = ''
      mkdir -p $out/share/applications
      cp -r ${appimageContents}/usr/share/icons $out/share
      install -m 444 ${appimageContents}/lm-studio.desktop $out/share/applications/      
      substituteInPlace $out/share/applications/lm-studio.desktop \
        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=lmstudio'

      # lms cli tool
      install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/

      ${final.patchelf}/bin/patchelf --set-interpreter "${final.stdenv.cc.bintools.dynamicLinker}" \
      --set-rpath "${final.stdenv.cc.cc.lib}/lib:${final.stdenv.cc.cc.lib}/lib64:$out/lib:${final.lib.makeLibraryPath [final.stdenv.cc.cc.lib]}" $out/bin/lms
    '';
  };
})
```

@cig0 can you approve/merge the PR?  Then I can try adding lms to another PR (or you can roll it in to this).
