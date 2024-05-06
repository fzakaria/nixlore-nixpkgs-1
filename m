From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider profiler fails to start
Date: Mon, 06 May 2024 17:49:32 +0000
Message-ID: <304769.c2096592658@nixpkgs.nixlore.dev>
In-Reply-To: <304769@nixpkgs.nixlore.dev>
References: <304769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304769#issuecomment-2096592658
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to patch another binary inside of a jar. Here is my working overlay: 
```
 jetbrains =
                 
                  let extraLdPath = with final; with xorg; [ 
                                icu 
                                udev 
                                libX11
                                libICE
                                libSM
                                mesa
                                fontconfig
                                gtk3
                                libGL
                                libglvnd
                                libGLU
                                final.stdenv.cc.cc 
                                ]; in
                  prev.jetbrains // {
                            rider = prev.jetbrains.rider.overrideAttrs (oldAttrs: rec {
                              inherit extraLdPath;
                              # look at nixpkgs derivation for explanations
                              postInstall =  
                                oldAttrs.postInstall + 
                                ''
                                  extra="${final.lib.makeLibraryPath extraLdPath}"
                                  echo "extra: $extra"
                                  IFS=':' 
                                  for libpath in $extra; do 
                                    ln -sf "$libpath"/* $out/rider/plugins/dotTrace.dotMemory/DotFiles/ 
                                  done
                                  unset IFS 
                                  
                                  interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
                                  patchelf --set-rpath ${final.lib.makeLibraryPath extraLdPath} $out/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
                                  patchelf --set-interpreter $interp $out/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers.Rider
                                  
                                  jar=$(find $out -name "skiko-awt-runtime-linux-x64*.jar")
                                  ${final.jdk}/bin/jar xvf $jar libskiko-linux-x64.so
                                  patchelf --set-rpath ${final.lib.makeLibraryPath extraLdPath} libskiko-linux-x64.so
                                  ${final.jdk}/bin/jar uvf $jar libskiko-linux-x64.so
                                  rm -f libskiko-linux-x64.so
                                  
                                '';
```
