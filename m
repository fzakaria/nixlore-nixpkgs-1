From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: fix build with disabled X11
Date: Mon, 09 Jun 2025 06:25:56 +0000
Message-ID: <414799.c2954778790@nixpkgs.nixlore.dev>
In-Reply-To: <414799@nixpkgs.nixlore.dev>
References: <414799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414799#issuecomment-2954778790
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the `environment.noXlibs = true` parameter.

Error:
```
Dependency glib-2.0 found: YES 2.84.1 (cached)
Program /nix/store/h181byhbm1sw49r449krkyj3a0n0ins2-glib-2.84.1-dev/bin/glib-mkenums found: YES (/nix/store/h181byhbm1sw49r449krkyj3a0n0ins2-glib-2.84.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.84.1 (cached)
Program /nix/store/h181byhbm1sw49r449krkyj3a0n0ins2-glib-2.84.1-dev/bin/glib-mkenums found: YES (/nix/store/h181byhbm1sw49r449krkyj3a0n0ins2-glib-2.84.1-dev/bin/glib-mkenums)
Checking for function "memfd_create" : YES
Message: GStreamer OpenGL integration disabled via options.
Run-time dependency alsa found: YES 1.2.13
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency cdparanoia-3 found: NO (tried pkgconfig and cmake)
Library cdda_paranoia found: YES
Library cdda_interface found: YES
Header "cdda/cdda_interface.h" has symbol "cdda_open" : NO
Header "cdda_interface.h" has symbol "cdda_open" : YES
Compiler for C supports arguments -Wno-discarded-qualifiers: YES
Compiler for C supports arguments -Wno-incompatible-pointer-types-discards-qualifiers: NO
Compiler for C supports arguments -Wno-unused-variable: YES
Dependency libvisual-0.4 skipped: feature libvisual disabled
Run-time dependency ogg found: YES 1.3.5
Run-time dependency opus found: YES 1.5.2
Run-time dependency pangocairo found: YES 1.56.3
Run-time dependency theoradec found: YES 1.2.0
Run-time dependency theoraenc found: YES 1.2.0
Run-time dependency vorbis found: YES 1.3.7
Run-time dependency vorbisenc found: YES 1.3.7
Run-time dependency vorbisidec found: YES 1.2.1
Run-time dependency xext found: NO (tried pkgconfig)

sys/meson.build:3:11: ERROR: Dependency "xext" not found, tried pkgconfig

A full log can be found at /build/gst-plugins-base-1.26.0/build/meson-logs/meson-log.txt
error: builder for '/nix/store/5zw0baikbb6dykc95dwxdprlgl28q3j4-gst-plugins-base-1.26.0.drv' failed with exit code 1

```
