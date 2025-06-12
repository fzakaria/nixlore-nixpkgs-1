From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Thu, 12 Jun 2025 07:12:08 +0000
Message-ID: <414360.r2919809796@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#pullrequestreview-2919809796
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes so far look fine to me!

But I'm not seeing any changes to the Linphone desktop derivation. Are you still working on that, or are you only interested in updating the Linphone SDK ?

Currently it fails to build with
```log
❯ nix run github:felixsinger/nixpkgs/pkgs/linphone/update-5.2.6#linphone
error: builder for '/nix/store/322p671gm0gnfzhh5lz9l4akzkbsaxv4-msopenh264-linphone-4.4.1.drv' failed with exit code 1;
       last 25 log lines:
       >   compatibility with CMake 3.10 and below the legacy GL library will be used.
       > Call Stack (most recent call first):
       >   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
       >   /nix/store/bkqfj1rjrbk43dsfgq7b0mh8s3hy8264-mediastreamer2-5.3.72/share/Mediastreamer2/cmake/Mediastreamer2Config.cmake:135 (find_dependency)
       >   CMakeLists.txt:53 (find_package)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > -- Found OpenGL: /nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0/lib/libOpenGL.so
       > -- Found GLEW: /nix/store/5k2v23sfcbrhslskqs31zj2d2gyacnyx-glew-2.2.0-dev/lib/cmake/glew/glew-config.cmake
       > -- Found VPX: vpx
       > -- Found TurboJpeg: turbojpeg
       > CMake Error at CMakeLists.txt:54 (find_package):
       >   Could not find a package configuration file provided by "ortp" with any of
       >   the following names:
       >
       >     ortpConfig.cmake
       >     ortp-config.cmake
       >
       >   Add the installation prefix of "ortp" to CMAKE_PREFIX_PATH or set
       >   "ortp_DIR" to a directory containing one of the above files.  If "ortp"
       >   provides a separate development package or SDK, be sure it has been
       >   installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/322p671gm0gnfzhh5lz9l4akzkbsaxv4-msopenh264-linphone-4.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/zfwmz9623zhmh73fxxnz4c7x9aw4swv6-linphone-desktop-5.1.2.drv' failed to build
```
