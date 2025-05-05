From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/54] haskell-modules/configuration-hackage2nix: run keep-sorted on main.yaml
Date: Mon, 05 May 2025 12:40:30 +0000
Message-ID: <404362.patch.63b7dbb9d56d@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/63b7dbb9d56d326bba0d07c9b660b4fac54507bd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       | 300 +++++++++---------
 1 file changed, 150 insertions(+), 150 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4792b0a7c299..a624eefeb54d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -25,30 +25,22 @@
 # not work.
 # keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
+  - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
+  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
+  - diagrams-input < 0.1.4
+  - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
-  - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
-  - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
   # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
   - hnix-store-remote < 0.7
-  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
-  - diagrams-input < 0.1.4
-  # 2024-12-31: last version that's compatible with GHC < 9.9
-  - htree < 0.2.0.0
   # 2025-01-17: need to match stackage version of hosc
   - hsc3 < 0.21
+  # 2024-12-31: last version that's compatible with GHC < 9.9
+  - htree < 0.2.0.0
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
 extra-packages:
-  - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
-  - Cabal == 3.10.*
-  - Cabal == 3.12.*                     # version required for cabal-install and other packages
-  - Cabal-syntax == 3.6.*               # Dummy package that ensures packages depending on Cabal-syntax can work for Cabal < 3.8
-  - Cabal-syntax == 3.8.*               # version required for ormolu and fourmolu on ghc 9.0
-  - Cabal-syntax == 3.10.*
-  - Cabal-syntax == 3.12.*              # version required for cabal-install and other packages
-  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
   - aeson < 2                           # required by pantry-0.5.2
   - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
   - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
@@ -56,6 +48,13 @@ extra-packages:
   - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
   - apply-refact == 0.9.*               # 2022-12-12: needed for GHC < 9.2
   - attoparsec == 0.13.*                # 2022-02-23: Needed to compile elm for now
+  - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
+  - Cabal == 3.10.*
+  - Cabal == 3.12.*                     # version required for cabal-install and other packages
+  - Cabal-syntax == 3.6.*               # Dummy package that ensures packages depending on Cabal-syntax can work for Cabal < 3.8
+  - Cabal-syntax == 3.8.*               # version required for ormolu and fourmolu on ghc 9.0
+  - Cabal-syntax == 3.10.*
+  - Cabal-syntax == 3.12.*              # version required for cabal-install and other packages
   - commonmark-pandoc < 0.2.3           # 2025-04-06: Needed for pandoc 3.6
   - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
@@ -112,6 +111,7 @@ extra-packages:
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: preserve for ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: preserve for ghc < 9.2
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
+  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
   - simple-get-opt < 0.5                # 2025-05-01: for crux-0.7.2
   - stylish-haskell == 0.14.4.0         # 2022-09-19: preserve for ghc 9.0
   - stylish-haskell == 0.14.5.0         # 2025-04-14: needed for hls with ghc-lib 9.6
@@ -198,12 +198,12 @@ package-maintainers:
     - hevm
   athas:
     - futhark
+  bdesham:
+    - pinboard-notes-backup
   berberman:
     - nvfetcher
     - arch-web
     - uusi
-  bdesham:
-    - pinboard-notes-backup
   cdepillabout:
     - cloudy
     - password
@@ -355,6 +355,27 @@ package-maintainers:
     - tz
     - weeder
     - witch
+  mpscholten:
+    - ihp-hsx
+    - push-notify-apn
+    - hs-pkpass
+    - raven-haskell
+    - stripe-concepts
+    - stripe-signature
+    - http2-client
+    - zip
+    - currencies
+    - string-random
+    - inflections
+    - pcre-heavy
+    - mmark
+    - mmark-ext
+    - typerep-map
+    - minio-hs
+    - smtp-mail
+    - pdftotext
+    - warp-systemd
+    - amazonka
   ncfavier:
     - irc-client
     - lambdabot
@@ -509,24 +530,6 @@ package-maintainers:
     - rest-rewrite
   terlar:
     - nix-diff
-  turion:
-    - Agda
-    - cabal-gild
-    - dunai
-    - essence-of-live-coding
-    - essence-of-live-coding-gloss
-    - essence-of-live-coding-pulse
-    - essence-of-live-coding-quickcheck
-    - essence-of-live-coding-warp
-    - finite-typelits
-    - has-transformers
-    - monad-bayes
-    - monad-schedule
-    - pulse-simple
-    - rhine
-    - rhine-gloss
-    - simple-affine-space
-    - time-domain
   thielema:
     - accelerate-arithmetic
     - accelerate-fftw
@@ -645,238 +648,235 @@ package-maintainers:
     - magico
     - resistor-cube
     - linear-circuit
+  turion:
+    - Agda
+    - cabal-gild
+    - dunai
+    - essence-of-live-coding
+    - essence-of-live-coding-gloss
+    - essence-of-live-coding-pulse
+    - essence-of-live-coding-quickcheck
+    - essence-of-live-coding-warp
+    - finite-typelits
+    - has-transformers
+    - monad-bayes
+    - monad-schedule
+    - pulse-simple
+    - rhine
+    - rhine-gloss
+    - simple-affine-space
+    - time-domain
   utdemir:
     - nix-tree
-  zowoq:
-    - ShellCheck
-  mpscholten:
-    - ihp-hsx
-    - push-notify-apn
-    - hs-pkpass
-    - raven-haskell
-    - stripe-concepts
-    - stripe-signature
-    - http2-client
-    - zip
-    - currencies
-    - string-random
-    - inflections
-    - pcre-heavy
-    - mmark
-    - mmark-ext
-    - typerep-map
-    - minio-hs
-    - smtp-mail
-    - pdftotext
-    - warp-systemd
-    - amazonka
   wolfgangwalther:
     - postgres-websockets
     - postgrest
+  zowoq:
+    - ShellCheck
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no
 unsupported-platforms:
+
   Allure:                                       [ platforms.darwin ]
+  alsa-mixer:                                   [ platforms.linux ]
+  alsa-pcm:                                     [ platforms.linux ]
+  alsa-seq:                                     [ platforms.linux ]
+  AWin32Console:                                [ platforms.windows ]
+  barbly:                                       [ platforms.darwin ]
   bdcs-api:                                     [ platforms.darwin ]
   bindings-directfb:                            [ platforms.darwin ]
+  bindings-parport:                             [ platforms.linux ] # parport is a linux kernel component
   bindings-sane:                                [ platforms.darwin ]
+  blake3:                                       [ platforms.x86 ] # uses x86 intrinsics
+  btrfs:                                        [ platforms.linux ] # depends on linux
   bustle:                                       [ platforms.darwin ] # uses glibc-specific ptsname_r
   bytelog:                                      [ platforms.darwin ] # due to posix-api
+  bytepatch:                                    [ platforms.x86 ] # due to blake3
   camfort:                                      [ aarch64-linux ]
-  chalkboard:                                   [ platforms.darwin ] # depends on Codec-Image-DevIL
   chalkboard-viewer:                            [ platforms.darwin ] # depends on chalkboard
+  chalkboard:                                   [ platforms.darwin ] # depends on Codec-Image-DevIL
   charsetdetect:                                [ aarch64-linux ] # not supported by vendored lib / not configured properly https://github.com/batterseapower/libcharsetdetect/issues/3
   Codec-Image-DevIL:                            [ platforms.darwin ] # depends on mesa
   coinor-clp:                                   [ aarch64-linux ] # aarch64-linux is not supported by required system dependency clp
+  cpuid:                                        [ platforms.x86 ] # needs to be i386 compatible (IA-32)
+  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers
+  crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
   cut-the-crap:                                 [ platforms.darwin ]
+  d3d11binding:                                 [ platforms.windows ]
+  DirectSound:                                  [ platforms.windows ]
+  dx9base:                                      [ platforms.windows ]
+  dx9d3d:                                       [ platforms.windows ]
+  dx9d3dx:                                      [ platforms.windows ]
+  emanote:                                      [ x86_64-darwin ] # Depends on stork which is broken on macOS sdk < 10.14
+  erebos-tester:                                [ platforms.linux ] # depends on linux-namespaces
   essence-of-live-coding-PortMidi:              [ platforms.darwin ]
   Euterpea:                                     [ platforms.darwin ]
+  evdev-streamly:                               [ platforms.linux ]
+  evdev:                                        [ platforms.linux ]
   follow-file:                                  [ platforms.darwin ]
   freenect:                                     [ platforms.darwin ]
   FTGL:                                         [ platforms.darwin ]
   fuzzytime:                                    [ platforms.darwin ] # https://github.com/kamwitsta/fuzzytime/issues/2
+  geomancy-layout:                              [ platforms.x86 ] # x86 intrinsics
+  geomancy:                                     [ platforms.x86 ] # x86 intrinsics
   ghc-gc-hook:                                  [ platforms.darwin ] # requires C11 threads which Apple doesn't support
+  ghcjs-base:                                   [ javascript-ghcjs ]
+  ghcjs-dom-javascript:                         [ javascript-ghcjs ]
   gi-adwaita:                                   [ platforms.darwin ]
-  gi-dbusmenugtk3:                              [ platforms.darwin ]
   gi-dbusmenu:                                  [ platforms.darwin ]
+  gi-dbusmenugtk3:                              [ platforms.darwin ]
   gi-ggit:                                      [ platforms.darwin ]
   gi-gtk-layer-shell:                           [ platforms.darwin ] # depends on gtk-layer-shell which is not supported on darwin
+  gi-gtkosxapplication:                         [ platforms.darwin ]
   gi-ibus:                                      [ platforms.darwin ]
   gi-javascriptcore:                            [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-ostree:                                    [ platforms.darwin ]
   gi-vte:                                       [ platforms.darwin ]
-  gi-webkit2webextension:                       [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-webkit2:                                   [ platforms.darwin ] # webkitgtk marked broken on darwin
+  gi-webkit2webextension:                       [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-wnck:                                      [ platforms.darwin ]
   gl:                                           [ platforms.darwin ] # depends on mesa
   GLHUI:                                        [ platforms.darwin ] # depends on mesa
   gnome-keyring:                                [ platforms.darwin ]
   grid-proto:                                   [ platforms.darwin ]
+  gtk-mac-integration:                          [ platforms.darwin ]
   gtk-sni-tray:                                 [ platforms.darwin ]
+  gtk3-mac-integration:                         [ platforms.darwin ]
   h-raylib:                                     [ platforms.darwin ] # depends on mesa
+  halide-haskell:                               [ platforms.linux ]
+  halide-JuicyPixels:                           [ platforms.linux ]
   haskell-snake:                                [ platforms.darwin ]
+  hb3sum:                                       [ platforms.x86 ] # due to blake3
   hcwiid:                                       [ platforms.darwin ]
   HDRUtils:                                     [ platforms.darwin ]
+  HFuse:                                        [ platforms.linux ]
   hinotify-bytestring:                          [ platforms.darwin ]
+  hommage-ds:                                   [ platforms.windows ]
   honk:                                         [ platforms.darwin ]
+  hpapi:                                        [ platforms.linux ] # limited by pkgs.papi
+  HQu:                                          [ platforms.x86 ] # vendored C++ library needs i686/x86_64
+  hs-swisstable-hashtables-class:               [ platforms.x86_64 ] # depends on swisstable, which Needs AVX2
+  hsignal:                                      [ platforms.x86 ] # -msse2
   HSoM:                                         [ platforms.darwin ]
+  htune:                                        [ platforms.linux ] # depends on alsa-pcm
+  hw-prim-bits:                                 [ platforms.x86 ] # x86 assembler
+  inline-asm:                                   [ platforms.x86 ] # x86 assembler
   intricacy:                                    [ platforms.darwin ] # depends on mesa
   iwlib:                                        [ platforms.darwin ]
   Jazzkell:                                     [ platforms.darwin ] # depends on Euterpea
   jsaddle-webkit2gtk:                           [ platforms.darwin ]
+  jsaddle-wkwebview:                            [ platforms.darwin ]
+  keid-core:                                    [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-frp-banana:                              [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-geometry:                                [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-render-basic:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-resource-gltf:                           [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-sound-openal:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-ui-dearimgui:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  kmonad:                                       [ platforms.darwin ]
+  kqueue:                                       [ platforms.netbsd, platforms.freebsd, platforms.openbsd, platforms.darwin ]
   Kulitta:                                      [ platforms.darwin ] # depends on Euterpea
   LambdaHack:                                   [ platforms.darwin ]
   large-hashable:                               [ aarch64-linux ] # https://github.com/factisresearch/large-hashable/issues/17
+  libfuse3:                                     [ platforms.linux ]
   libmodbus:                                    [ platforms.darwin ]
   libsystemd-journal:                           [ platforms.darwin ]
   libtelnet:                                    [ platforms.darwin ]
   libvirt-hs:                                   [ platforms.darwin ] # spidermonkey is not supported on darwin
   libzfs:                                       [ platforms.darwin ]
   linearEqSolver:                               [ aarch64-linux ]
+  linux-evdev:                                  [ platforms.linux ]
+  linux-file-extents:                           [ platforms.linux ]
+  linux-inotify:                                [ platforms.linux ]
+  linux-mount:                                  [ platforms.linux ]
+  linux-namespaces:                             [ platforms.linux ]
   lio-fs:                                       [ platforms.darwin ]
   logging-facade-journald:                      [ platforms.darwin ]
   longshot:                                     [ aarch64-linux ]
-  mpi-hs:                                       [ aarch64-linux, platforms.darwin ]
+  lxc:                                          [ platforms.linux ]
+  memfd:                                        [ platforms.linux ]
+  midi-alsa:                                    [ platforms.linux ] # alsa-core only supported on linux
+  midisurface:                                  [ platforms.linux ] # alsa-core only supported on linux
+  miso-action-logger:                           [ javascript-ghcjs ] # https://github.com/Lermex/miso-action-logger/issues/1
+  miso-examples:                                [ javascript-ghcjs ]
   mpi-hs-binary:                                [ aarch64-linux, platforms.darwin ]
   mpi-hs-cereal:                                [ aarch64-linux, platforms.darwin ]
   mpi-hs-store:                                 [ aarch64-linux, platforms.darwin ]
+  mpi-hs:                                       [ aarch64-linux, platforms.darwin ]
   mplayer-spot:                                 [ aarch64-linux, platforms.darwin ]
   mptcp-pm:                                     [ platforms.darwin ]
   netlink:                                      [ platforms.darwin ]
   network-unexceptional:                        [ platforms.darwin ] # depends on posix-api
   notifications-tray-icon:                      [ platforms.darwin ] # depends on gi-dbusmenu
   oculus:                                       [ platforms.darwin ]
+  OrderedBits:                                  [ platforms.x86 ] # lacks implementations for non-x86: https://github.com/choener/OrderedBits/blob/401cbbe933b1635aa33e8e9b29a4a570b0a8f044/lib/Data/Bits/Ordered.hs#L316
   ostree-pin:                                   [ platforms.darwin ] # depends on gi-ostree
   pam:                                          [ platforms.darwin ]
   parport:                                      [ platforms.darwin ]
   persist-state:                                [ aarch64-linux, armv7l-linux ] # https://github.com/minad/persist-state/blob/6fd68c0b8b93dec78218f6d5a1f4fa06ced4e896/src/Data/PersistState.hs#L122-L128
   piyo:                                         [ platforms.darwin ]
   PortMidi-simple:                              [ platforms.darwin ]
-  PortMidi:                                     [ platforms.darwin ]
   portmidi-utility:                             [ platforms.darwin ]
+  PortMidi:                                     [ platforms.darwin ]
   posix-api:                                    [ platforms.darwin ]
   Raincat:                                      [ platforms.darwin ]
   reactive-balsa:                               [ platforms.darwin ] # depends on alsa-core
+  reactivity:                                   [ platforms.windows ]
   reflex-dom-fragment-shader-canvas:            [ platforms.darwin, aarch64-linux ]
+  reflex-libtelnet:                             [ platforms.linux ] # pkgs.libtelnet only supports linux
   reflex-localize-dom:                          [ platforms.darwin, aarch64-linux ]
   rtlsdr:                                       [ platforms.darwin ]
   rubberband:                                   [ platforms.darwin ]
+  scat:                                         [ platforms.x86 ] # uses scrypt, which requries x86
+  scrypt:                                       [ platforms.x86 ] # https://github.com/informatikr/scrypt/issues/8
   SDL-mixer:                                    [ platforms.darwin ] # depends on mesa
   SDL-mpeg:                                     [ platforms.darwin ] # depends on mesa
   sdl2-mixer:                                   [ platforms.darwin ]
   sdl2-ttf:                                     [ platforms.darwin ]
   sdr:                                          [ platforms.darwin ] # depends on rtlsdr
   sensei:                                       [ platforms.darwin ]
+  seqalign:                                     [ platforms.x86 ] # x86 intrinsics
   sockets:                                      [ platforms.darwin ] # depends on posix-api
   spade:                                        [ platforms.darwin ] # depends on sdl2-mixer, which doesn't work on darwin
+  streamed:                                     [ platforms.linux] # alsa-core only supported on linux
+supported-platforms:
+  swisstable:                                   [ platforms.x86_64 ] # Needs AVX2
   synthesizer-alsa:                             [ platforms.darwin ]
+  systemd-api:                                  [ platforms.linux ]
   taffybar:                                     [ platforms.darwin ]
-  twirl:                                        [ platforms.darwin ] # depends on sdl2-mixer
-  emanote:                                      [ x86_64-darwin ] # Depends on stork which is broken on macOS sdk < 10.14
+  tasty-papi:                                   [ platforms.linux ] # limited by pkgs.papi
+  tcod-haskell:                                 [ platforms.linux ] # limited by pkgs.libtcod
   termonad:                                     [ platforms.darwin ]
   tokyotyrant-haskell:                          [ platforms.darwin ]
+  twirl:                                        [ platforms.darwin ] # depends on sdl2-mixer
+  udev:                                         [ platforms.linux ]
   Unixutils-shadow:                             [ platforms.darwin ]
   verifiable-expressions:                       [ aarch64-linux ]
   vrpn:                                         [ platforms.darwin ]
+  vty-windows:                                  [ platforms.windows ] # depends on Win32
+  vulkan-utils:                                 [ platforms.darwin ]
   vulkan:                                       [ i686-linux, armv7l-linux, platforms.darwin ]
   VulkanMemoryAllocator:                        [ i686-linux, armv7l-linux, platforms.darwin ]
-  vulkan-utils:                                 [ platforms.darwin ]
   webkit2gtk3-javascriptcore:                   [ platforms.darwin ]
-  wiringPi:                                     [ aarch64-darwin ]
-  xattr:                                        [ platforms.darwin ]
-  xgboost-haskell:                              [ aarch64-linux, armv7l-linux, platforms.darwin ]
-  xmobar:                                       [ platforms.darwin ]
-  xmonad-extras:                                [ platforms.darwin ]
-  xmonad-volume:                                [ platforms.darwin ]
-  xnobar:                                       [ platforms.darwin ]
-  kmonad:                                       [ platforms.darwin ]
-
-supported-platforms:
-  AWin32Console:                                [ platforms.windows ]
-  alsa-mixer:                                   [ platforms.linux ]
-  alsa-pcm:                                     [ platforms.linux ]
-  alsa-seq:                                     [ platforms.linux ]
-  barbly:                                       [ platforms.darwin ]
-  bindings-parport:                             [ platforms.linux ] # parport is a linux kernel component
-  blake3:                                       [ platforms.x86 ] # uses x86 intrinsics
-  btrfs:                                        [ platforms.linux ] # depends on linux
-  bytepatch:                                    [ platforms.x86 ] # due to blake3
-  cpuid:                                        [ platforms.x86 ] # needs to be i386 compatible (IA-32)
-  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers
-  crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
-  d3d11binding:                                 [ platforms.windows ]
-  DirectSound:                                  [ platforms.windows ]
-  dx9base:                                      [ platforms.windows ]
-  dx9d3d:                                       [ platforms.windows ]
-  dx9d3dx:                                      [ platforms.windows ]
-  erebos-tester:                                [ platforms.linux ] # depends on linux-namespaces
-  evdev:                                        [ platforms.linux ]
-  evdev-streamly:                               [ platforms.linux ]
-  geomancy:                                     [ platforms.x86 ] # x86 intrinsics
-  geomancy-layout:                              [ platforms.x86 ] # x86 intrinsics
-  gi-gtkosxapplication:                         [ platforms.darwin ]
-  ghcjs-base:                                   [ javascript-ghcjs ]
-  ghcjs-dom-javascript:                         [ javascript-ghcjs ]
-  gtk-mac-integration:                          [ platforms.darwin ]
-  gtk3-mac-integration:                         [ platforms.darwin ]
-  halide-haskell:                               [ platforms.linux ]
-  halide-JuicyPixels:                           [ platforms.linux ]
-  hb3sum:                                       [ platforms.x86 ] # due to blake3
-  hommage-ds:                                   [ platforms.windows ]
-  hpapi:                                        [ platforms.linux ] # limited by pkgs.papi
-  hsignal:                                      [ platforms.x86 ] # -msse2
-  HFuse:                                        [ platforms.linux ]
-  HQu:                                          [ platforms.x86 ] # vendored C++ library needs i686/x86_64
-  hs-swisstable-hashtables-class:               [ platforms.x86_64 ] # depends on swisstable, which Needs AVX2
-  htune:                                        [ platforms.linux ] # depends on alsa-pcm
-  hw-prim-bits:                                 [ platforms.x86 ] # x86 assembler
-  inline-asm:                                   [ platforms.x86 ] # x86 assembler
-  jsaddle-wkwebview:                            [ platforms.darwin ]
-  keid-core:                                    [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-frp-banana:                              [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-geometry:                                [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-render-basic:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-resource-gltf:                           [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-sound-openal:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-ui-dearimgui:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  kqueue:                                       [ platforms.netbsd, platforms.freebsd, platforms.openbsd, platforms.darwin ]
-  libfuse3:                                     [ platforms.linux ]
-  linux-evdev:                                  [ platforms.linux ]
-  linux-file-extents:                           [ platforms.linux ]
-  linux-inotify:                                [ platforms.linux ]
-  linux-mount:                                  [ platforms.linux ]
-  linux-namespaces:                             [ platforms.linux ]
-  lxc:                                          [ platforms.linux ]
-  memfd:                                        [ platforms.linux ]
-  midi-alsa:                                    [ platforms.linux ] # alsa-core only supported on linux
-  midisurface:                                  [ platforms.linux ] # alsa-core only supported on linux
-  miso-action-logger:                           [ javascript-ghcjs ] # https://github.com/Lermex/miso-action-logger/issues/1
-  miso-examples:                                [ javascript-ghcjs ]
-  OrderedBits:                                  [ platforms.x86 ] # lacks implementations for non-x86: https://github.com/choener/OrderedBits/blob/401cbbe933b1635aa33e8e9b29a4a570b0a8f044/lib/Data/Bits/Ordered.hs#L316
-  reactivity:                                   [ platforms.windows ]
-  reflex-libtelnet:                             [ platforms.linux ] # pkgs.libtelnet only supports linux
-  scat:                                         [ platforms.x86 ] # uses scrypt, which requries x86
-  scrypt:                                       [ platforms.x86 ] # https://github.com/informatikr/scrypt/issues/8
-  seqalign:                                     [ platforms.x86 ] # x86 intrinsics
-  streamed:                                     [ platforms.linux] # alsa-core only supported on linux
-  swisstable:                                   [ platforms.x86_64 ] # Needs AVX2
-  systemd-api:                                  [ platforms.linux ]
-  tasty-papi:                                   [ platforms.linux ] # limited by pkgs.papi
-  tcod-haskell:                                 [ platforms.linux ] # limited by pkgs.libtcod
-  udev:                                         [ platforms.linux ]
-  vty-windows:                                  [ platforms.windows ] # depends on Win32
   Win32-console:                                [ platforms.windows ]
   Win32-dhcp-server:                            [ platforms.windows ]
   Win32-errors:                                 [ platforms.windows ]
   Win32-extras:                                 [ platforms.windows ]
   Win32-junction-point:                         [ platforms.windows ]
   Win32-notify:                                 [ platforms.windows ]
-  Win32:                                        [ platforms.windows ]
   Win32-security:                               [ platforms.windows ]
-  Win32-services:                               [ platforms.windows ]
   Win32-services-wrapper:                       [ platforms.windows ]
+  Win32-services:                               [ platforms.windows ]
+  Win32:                                        [ platforms.windows ]
+  wiringPi:                                     [ aarch64-darwin ]
+  xattr:                                        [ platforms.darwin ]
+  xgboost-haskell:                              [ aarch64-linux, armv7l-linux, platforms.darwin ]
   XInput:                                       [ platforms.windows ]
+  xmobar:                                       [ platforms.darwin ]
+  xmonad-extras:                                [ platforms.darwin ]
+  xmonad-volume:                                [ platforms.darwin ]
+  xnobar:                                       [ platforms.darwin ]
   yesod-auth-simple:                            [ platforms.x86 ] # requires scrypt which only supports x86
 # keep-sorted end
 
