From: "Mansindam" <Mansindam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libSDL3
Date: Fri, 27 Dec 2024 20:16:32 +0000
Message-ID: <324694.c2564004513@nixpkgs.nixlore.dev>
In-Reply-To: <324694@nixpkgs.nixlore.dev>
References: <324694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2564004513
X-GitHub-Login: Mansindam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build sdl3 with this environment, should be a good starting point for whoever can package these
<https://wiki.libsdl.org/SDL3/SourceCode>
```
          nativeBuildInputs = [ autoreconfHook pkg-config ];
          buildInputs = with xorg; [ buildPackages.stdenv git makeWrapper cmake ninja alsaLib libpulseaudio jack2 sndio mesa mesa_glu dbus systemd fcitx5
            wayland wayland-scanner
            ibus.dev
            libX11 libXext libXrandr libXcursor libXfixes libXi libXScrnSaver libxkbcommon
            glib pcre pcre2 libselinux libsepol util-linux
          ];
        };
      };
              buildPhase = ''
                cmake -S . -B build && cmake --build build && cmake --install build
              '';

              installPhase = ''
                mkdir -p $out/lib
                cp build/lib* $out/lib
                cp -r include/ $out/include
                '';
            };
          }
 ```
Unfortunately although I can include headers and link the examples, running them (on wayland) fails:
sdl_init_video fail: No available video device
