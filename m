From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider profiler fails to start
Date: Sun, 05 May 2024 08:26:09 +0000
Message-ID: <304769.c2094682620@nixpkgs.nixlore.dev>
In-Reply-To: <304769@nixpkgs.nixlore.dev>
References: <304769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304769#issuecomment-2094682620
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is what I have tried. it doesn't fail to load libraries any more, but fail to start nonetheless. perhaps it tries to create  a folder under `/nix/store/...` where binaries are. see log in attach.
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
                                final.stdenv.cc.cc 
                                ]; in 
                 
                  prev.jetbrains // {
                            rider = prev.jetbrains.rider.overrideAttrs (oldAttrs: rec {
                              inherit extraLdPath;
                              postInstall =  
                                oldAttrs.postInstall + 
                                ''
                                  extra="${final.lib.makeLibraryPath extraLdPath}"
                                  echo "extra: $extra"
                                  IFS=':' 
                                  for libpath in $extra; do 
                                    ln -sf "$libpath"/* $out/rider/plugins/dotTrace.dotMemory/DotFiles/ 
                                  done
                                  
                                  interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
                                  patchelf --set-rpath ${final.lib.makeLibraryPath extraLdPath} $out/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
                                  patchelf --set-interpreter $interp $out/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers.Rider
        
                                  ls -al $out/rider/plugins/dotTrace.dotMemory/DotFiles/
                                  unset IFS 
                                '';

                          });
                      };
```

[2024_05_05_08_07_33_2393.log](https://github.com/NixOS/nixpkgs/files/15212220/2024_05_05_08_07_33_2393.log)
