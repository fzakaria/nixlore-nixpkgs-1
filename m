From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/54] Revert "haskell-modules/configuration-hackage2nix: run keep-sorted on main.yaml"
Date: Mon, 05 May 2025 12:40:52 +0000
Message-ID: <404362.patch.55a863d13be6@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/55a863d13be6300bcefdc32f95a5cb0293266726
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 63b7dbb9d56d326bba0d07c9b660b4fac54507bd.

Reason for revert: one “sorted part” that was declared included both
supported-systems and unsupported-systems, causing elements to be
shuffled between those and causing unintended changes.
---
 .../configuration-hackage2nix/main.yaml       | 300 +++++++++---------
 .../haskell-modules/hackage-packages.nix      | 174 +++++-----
 2 files changed, 237 insertions(+), 237 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index a624eefeb54d..4792b0a7c299 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -25,29 +25,22 @@
 # not work.
 # keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
-  - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
-  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
-  - diagrams-input < 0.1.4
-  - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
+  - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
+  - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
   # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
   - hnix-store-remote < 0.7
-  # 2025-01-17: need to match stackage version of hosc
-  - hsc3 < 0.21
+  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
+  - diagrams-input < 0.1.4
   # 2024-12-31: last version that's compatible with GHC < 9.9
   - htree < 0.2.0.0
+  # 2025-01-17: need to match stackage version of hosc
+  - hsc3 < 0.21
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
 extra-packages:
-  - aeson < 2                           # required by pantry-0.5.2
-  - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
-  - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
-  - ansi-terminal-types == 0.11.5       # 2025-02-27: required for ghcjs
-  - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
-  - apply-refact == 0.9.*               # 2022-12-12: needed for GHC < 9.2
-  - attoparsec == 0.13.*                # 2022-02-23: Needed to compile elm for now
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
   - Cabal == 3.10.*
   - Cabal == 3.12.*                     # version required for cabal-install and other packages
@@ -55,6 +48,14 @@ extra-packages:
   - Cabal-syntax == 3.8.*               # version required for ormolu and fourmolu on ghc 9.0
   - Cabal-syntax == 3.10.*
   - Cabal-syntax == 3.12.*              # version required for cabal-install and other packages
+  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
+  - aeson < 2                           # required by pantry-0.5.2
+  - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
+  - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
+  - ansi-terminal-types == 0.11.5       # 2025-02-27: required for ghcjs
+  - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
+  - apply-refact == 0.9.*               # 2022-12-12: needed for GHC < 9.2
+  - attoparsec == 0.13.*                # 2022-02-23: Needed to compile elm for now
   - commonmark-pandoc < 0.2.3           # 2025-04-06: Needed for pandoc 3.6
   - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
@@ -111,7 +112,6 @@ extra-packages:
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: preserve for ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: preserve for ghc < 9.2
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
-  - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
   - simple-get-opt < 0.5                # 2025-05-01: for crux-0.7.2
   - stylish-haskell == 0.14.4.0         # 2022-09-19: preserve for ghc 9.0
   - stylish-haskell == 0.14.5.0         # 2025-04-14: needed for hls with ghc-lib 9.6
@@ -198,12 +198,12 @@ package-maintainers:
     - hevm
   athas:
     - futhark
-  bdesham:
-    - pinboard-notes-backup
   berberman:
     - nvfetcher
     - arch-web
     - uusi
+  bdesham:
+    - pinboard-notes-backup
   cdepillabout:
     - cloudy
     - password
@@ -355,27 +355,6 @@ package-maintainers:
     - tz
     - weeder
     - witch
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
   ncfavier:
     - irc-client
     - lambdabot
@@ -530,6 +509,24 @@ package-maintainers:
     - rest-rewrite
   terlar:
     - nix-diff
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
   thielema:
     - accelerate-arithmetic
     - accelerate-fftw
@@ -648,235 +645,238 @@ package-maintainers:
     - magico
     - resistor-cube
     - linear-circuit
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
   utdemir:
     - nix-tree
+  zowoq:
+    - ShellCheck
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
   wolfgangwalther:
     - postgres-websockets
     - postgrest
-  zowoq:
-    - ShellCheck
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no
 unsupported-platforms:
-
   Allure:                                       [ platforms.darwin ]
-  alsa-mixer:                                   [ platforms.linux ]
-  alsa-pcm:                                     [ platforms.linux ]
-  alsa-seq:                                     [ platforms.linux ]
-  AWin32Console:                                [ platforms.windows ]
-  barbly:                                       [ platforms.darwin ]
   bdcs-api:                                     [ platforms.darwin ]
   bindings-directfb:                            [ platforms.darwin ]
-  bindings-parport:                             [ platforms.linux ] # parport is a linux kernel component
   bindings-sane:                                [ platforms.darwin ]
-  blake3:                                       [ platforms.x86 ] # uses x86 intrinsics
-  btrfs:                                        [ platforms.linux ] # depends on linux
   bustle:                                       [ platforms.darwin ] # uses glibc-specific ptsname_r
   bytelog:                                      [ platforms.darwin ] # due to posix-api
-  bytepatch:                                    [ platforms.x86 ] # due to blake3
   camfort:                                      [ aarch64-linux ]
-  chalkboard-viewer:                            [ platforms.darwin ] # depends on chalkboard
   chalkboard:                                   [ platforms.darwin ] # depends on Codec-Image-DevIL
+  chalkboard-viewer:                            [ platforms.darwin ] # depends on chalkboard
   charsetdetect:                                [ aarch64-linux ] # not supported by vendored lib / not configured properly https://github.com/batterseapower/libcharsetdetect/issues/3
   Codec-Image-DevIL:                            [ platforms.darwin ] # depends on mesa
   coinor-clp:                                   [ aarch64-linux ] # aarch64-linux is not supported by required system dependency clp
-  cpuid:                                        [ platforms.x86 ] # needs to be i386 compatible (IA-32)
-  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers
-  crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
   cut-the-crap:                                 [ platforms.darwin ]
-  d3d11binding:                                 [ platforms.windows ]
-  DirectSound:                                  [ platforms.windows ]
-  dx9base:                                      [ platforms.windows ]
-  dx9d3d:                                       [ platforms.windows ]
-  dx9d3dx:                                      [ platforms.windows ]
-  emanote:                                      [ x86_64-darwin ] # Depends on stork which is broken on macOS sdk < 10.14
-  erebos-tester:                                [ platforms.linux ] # depends on linux-namespaces
   essence-of-live-coding-PortMidi:              [ platforms.darwin ]
   Euterpea:                                     [ platforms.darwin ]
-  evdev-streamly:                               [ platforms.linux ]
-  evdev:                                        [ platforms.linux ]
   follow-file:                                  [ platforms.darwin ]
   freenect:                                     [ platforms.darwin ]
   FTGL:                                         [ platforms.darwin ]
   fuzzytime:                                    [ platforms.darwin ] # https://github.com/kamwitsta/fuzzytime/issues/2
-  geomancy-layout:                              [ platforms.x86 ] # x86 intrinsics
-  geomancy:                                     [ platforms.x86 ] # x86 intrinsics
   ghc-gc-hook:                                  [ platforms.darwin ] # requires C11 threads which Apple doesn't support
-  ghcjs-base:                                   [ javascript-ghcjs ]
-  ghcjs-dom-javascript:                         [ javascript-ghcjs ]
   gi-adwaita:                                   [ platforms.darwin ]
-  gi-dbusmenu:                                  [ platforms.darwin ]
   gi-dbusmenugtk3:                              [ platforms.darwin ]
+  gi-dbusmenu:                                  [ platforms.darwin ]
   gi-ggit:                                      [ platforms.darwin ]
   gi-gtk-layer-shell:                           [ platforms.darwin ] # depends on gtk-layer-shell which is not supported on darwin
-  gi-gtkosxapplication:                         [ platforms.darwin ]
   gi-ibus:                                      [ platforms.darwin ]
   gi-javascriptcore:                            [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-ostree:                                    [ platforms.darwin ]
   gi-vte:                                       [ platforms.darwin ]
-  gi-webkit2:                                   [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-webkit2webextension:                       [ platforms.darwin ] # webkitgtk marked broken on darwin
+  gi-webkit2:                                   [ platforms.darwin ] # webkitgtk marked broken on darwin
   gi-wnck:                                      [ platforms.darwin ]
   gl:                                           [ platforms.darwin ] # depends on mesa
   GLHUI:                                        [ platforms.darwin ] # depends on mesa
   gnome-keyring:                                [ platforms.darwin ]
   grid-proto:                                   [ platforms.darwin ]
-  gtk-mac-integration:                          [ platforms.darwin ]
   gtk-sni-tray:                                 [ platforms.darwin ]
-  gtk3-mac-integration:                         [ platforms.darwin ]
   h-raylib:                                     [ platforms.darwin ] # depends on mesa
-  halide-haskell:                               [ platforms.linux ]
-  halide-JuicyPixels:                           [ platforms.linux ]
   haskell-snake:                                [ platforms.darwin ]
-  hb3sum:                                       [ platforms.x86 ] # due to blake3
   hcwiid:                                       [ platforms.darwin ]
   HDRUtils:                                     [ platforms.darwin ]
-  HFuse:                                        [ platforms.linux ]
   hinotify-bytestring:                          [ platforms.darwin ]
-  hommage-ds:                                   [ platforms.windows ]
   honk:                                         [ platforms.darwin ]
-  hpapi:                                        [ platforms.linux ] # limited by pkgs.papi
-  HQu:                                          [ platforms.x86 ] # vendored C++ library needs i686/x86_64
-  hs-swisstable-hashtables-class:               [ platforms.x86_64 ] # depends on swisstable, which Needs AVX2
-  hsignal:                                      [ platforms.x86 ] # -msse2
   HSoM:                                         [ platforms.darwin ]
-  htune:                                        [ platforms.linux ] # depends on alsa-pcm
-  hw-prim-bits:                                 [ platforms.x86 ] # x86 assembler
-  inline-asm:                                   [ platforms.x86 ] # x86 assembler
   intricacy:                                    [ platforms.darwin ] # depends on mesa
   iwlib:                                        [ platforms.darwin ]
   Jazzkell:                                     [ platforms.darwin ] # depends on Euterpea
   jsaddle-webkit2gtk:                           [ platforms.darwin ]
-  jsaddle-wkwebview:                            [ platforms.darwin ]
-  keid-core:                                    [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-frp-banana:                              [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-geometry:                                [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-render-basic:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-resource-gltf:                           [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-sound-openal:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  keid-ui-dearimgui:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
-  kmonad:                                       [ platforms.darwin ]
-  kqueue:                                       [ platforms.netbsd, platforms.freebsd, platforms.openbsd, platforms.darwin ]
   Kulitta:                                      [ platforms.darwin ] # depends on Euterpea
   LambdaHack:                                   [ platforms.darwin ]
   large-hashable:                               [ aarch64-linux ] # https://github.com/factisresearch/large-hashable/issues/17
-  libfuse3:                                     [ platforms.linux ]
   libmodbus:                                    [ platforms.darwin ]
   libsystemd-journal:                           [ platforms.darwin ]
   libtelnet:                                    [ platforms.darwin ]
   libvirt-hs:                                   [ platforms.darwin ] # spidermonkey is not supported on darwin
   libzfs:                                       [ platforms.darwin ]
   linearEqSolver:                               [ aarch64-linux ]
-  linux-evdev:                                  [ platforms.linux ]
-  linux-file-extents:                           [ platforms.linux ]
-  linux-inotify:                                [ platforms.linux ]
-  linux-mount:                                  [ platforms.linux ]
-  linux-namespaces:                             [ platforms.linux ]
   lio-fs:                                       [ platforms.darwin ]
   logging-facade-journald:                      [ platforms.darwin ]
   longshot:                                     [ aarch64-linux ]
-  lxc:                                          [ platforms.linux ]
-  memfd:                                        [ platforms.linux ]
-  midi-alsa:                                    [ platforms.linux ] # alsa-core only supported on linux
-  midisurface:                                  [ platforms.linux ] # alsa-core only supported on linux
-  miso-action-logger:                           [ javascript-ghcjs ] # https://github.com/Lermex/miso-action-logger/issues/1
-  miso-examples:                                [ javascript-ghcjs ]
+  mpi-hs:                                       [ aarch64-linux, platforms.darwin ]
   mpi-hs-binary:                                [ aarch64-linux, platforms.darwin ]
   mpi-hs-cereal:                                [ aarch64-linux, platforms.darwin ]
   mpi-hs-store:                                 [ aarch64-linux, platforms.darwin ]
-  mpi-hs:                                       [ aarch64-linux, platforms.darwin ]
   mplayer-spot:                                 [ aarch64-linux, platforms.darwin ]
   mptcp-pm:                                     [ platforms.darwin ]
   netlink:                                      [ platforms.darwin ]
   network-unexceptional:                        [ platforms.darwin ] # depends on posix-api
   notifications-tray-icon:                      [ platforms.darwin ] # depends on gi-dbusmenu
   oculus:                                       [ platforms.darwin ]
-  OrderedBits:                                  [ platforms.x86 ] # lacks implementations for non-x86: https://github.com/choener/OrderedBits/blob/401cbbe933b1635aa33e8e9b29a4a570b0a8f044/lib/Data/Bits/Ordered.hs#L316
   ostree-pin:                                   [ platforms.darwin ] # depends on gi-ostree
   pam:                                          [ platforms.darwin ]
   parport:                                      [ platforms.darwin ]
   persist-state:                                [ aarch64-linux, armv7l-linux ] # https://github.com/minad/persist-state/blob/6fd68c0b8b93dec78218f6d5a1f4fa06ced4e896/src/Data/PersistState.hs#L122-L128
   piyo:                                         [ platforms.darwin ]
   PortMidi-simple:                              [ platforms.darwin ]
-  portmidi-utility:                             [ platforms.darwin ]
   PortMidi:                                     [ platforms.darwin ]
+  portmidi-utility:                             [ platforms.darwin ]
   posix-api:                                    [ platforms.darwin ]
   Raincat:                                      [ platforms.darwin ]
   reactive-balsa:                               [ platforms.darwin ] # depends on alsa-core
-  reactivity:                                   [ platforms.windows ]
   reflex-dom-fragment-shader-canvas:            [ platforms.darwin, aarch64-linux ]
-  reflex-libtelnet:                             [ platforms.linux ] # pkgs.libtelnet only supports linux
   reflex-localize-dom:                          [ platforms.darwin, aarch64-linux ]
   rtlsdr:                                       [ platforms.darwin ]
   rubberband:                                   [ platforms.darwin ]
-  scat:                                         [ platforms.x86 ] # uses scrypt, which requries x86
-  scrypt:                                       [ platforms.x86 ] # https://github.com/informatikr/scrypt/issues/8
   SDL-mixer:                                    [ platforms.darwin ] # depends on mesa
   SDL-mpeg:                                     [ platforms.darwin ] # depends on mesa
   sdl2-mixer:                                   [ platforms.darwin ]
   sdl2-ttf:                                     [ platforms.darwin ]
   sdr:                                          [ platforms.darwin ] # depends on rtlsdr
   sensei:                                       [ platforms.darwin ]
-  seqalign:                                     [ platforms.x86 ] # x86 intrinsics
   sockets:                                      [ platforms.darwin ] # depends on posix-api
   spade:                                        [ platforms.darwin ] # depends on sdl2-mixer, which doesn't work on darwin
-  streamed:                                     [ platforms.linux] # alsa-core only supported on linux
-supported-platforms:
-  swisstable:                                   [ platforms.x86_64 ] # Needs AVX2
   synthesizer-alsa:                             [ platforms.darwin ]
-  systemd-api:                                  [ platforms.linux ]
   taffybar:                                     [ platforms.darwin ]
-  tasty-papi:                                   [ platforms.linux ] # limited by pkgs.papi
-  tcod-haskell:                                 [ platforms.linux ] # limited by pkgs.libtcod
+  twirl:                                        [ platforms.darwin ] # depends on sdl2-mixer
+  emanote:                                      [ x86_64-darwin ] # Depends on stork which is broken on macOS sdk < 10.14
   termonad:                                     [ platforms.darwin ]
   tokyotyrant-haskell:                          [ platforms.darwin ]
-  twirl:                                        [ platforms.darwin ] # depends on sdl2-mixer
-  udev:                                         [ platforms.linux ]
   Unixutils-shadow:                             [ platforms.darwin ]
   verifiable-expressions:                       [ aarch64-linux ]
   vrpn:                                         [ platforms.darwin ]
-  vty-windows:                                  [ platforms.windows ] # depends on Win32
-  vulkan-utils:                                 [ platforms.darwin ]
   vulkan:                                       [ i686-linux, armv7l-linux, platforms.darwin ]
   VulkanMemoryAllocator:                        [ i686-linux, armv7l-linux, platforms.darwin ]
+  vulkan-utils:                                 [ platforms.darwin ]
   webkit2gtk3-javascriptcore:                   [ platforms.darwin ]
+  wiringPi:                                     [ aarch64-darwin ]
+  xattr:                                        [ platforms.darwin ]
+  xgboost-haskell:                              [ aarch64-linux, armv7l-linux, platforms.darwin ]
+  xmobar:                                       [ platforms.darwin ]
+  xmonad-extras:                                [ platforms.darwin ]
+  xmonad-volume:                                [ platforms.darwin ]
+  xnobar:                                       [ platforms.darwin ]
+  kmonad:                                       [ platforms.darwin ]
+
+supported-platforms:
+  AWin32Console:                                [ platforms.windows ]
+  alsa-mixer:                                   [ platforms.linux ]
+  alsa-pcm:                                     [ platforms.linux ]
+  alsa-seq:                                     [ platforms.linux ]
+  barbly:                                       [ platforms.darwin ]
+  bindings-parport:                             [ platforms.linux ] # parport is a linux kernel component
+  blake3:                                       [ platforms.x86 ] # uses x86 intrinsics
+  btrfs:                                        [ platforms.linux ] # depends on linux
+  bytepatch:                                    [ platforms.x86 ] # due to blake3
+  cpuid:                                        [ platforms.x86 ] # needs to be i386 compatible (IA-32)
+  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers
+  crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
+  d3d11binding:                                 [ platforms.windows ]
+  DirectSound:                                  [ platforms.windows ]
+  dx9base:                                      [ platforms.windows ]
+  dx9d3d:                                       [ platforms.windows ]
+  dx9d3dx:                                      [ platforms.windows ]
+  erebos-tester:                                [ platforms.linux ] # depends on linux-namespaces
+  evdev:                                        [ platforms.linux ]
+  evdev-streamly:                               [ platforms.linux ]
+  geomancy:                                     [ platforms.x86 ] # x86 intrinsics
+  geomancy-layout:                              [ platforms.x86 ] # x86 intrinsics
+  gi-gtkosxapplication:                         [ platforms.darwin ]
+  ghcjs-base:                                   [ javascript-ghcjs ]
+  ghcjs-dom-javascript:                         [ javascript-ghcjs ]
+  gtk-mac-integration:                          [ platforms.darwin ]
+  gtk3-mac-integration:                         [ platforms.darwin ]
+  halide-haskell:                               [ platforms.linux ]
+  halide-JuicyPixels:                           [ platforms.linux ]
+  hb3sum:                                       [ platforms.x86 ] # due to blake3
+  hommage-ds:                                   [ platforms.windows ]
+  hpapi:                                        [ platforms.linux ] # limited by pkgs.papi
+  hsignal:                                      [ platforms.x86 ] # -msse2
+  HFuse:                                        [ platforms.linux ]
+  HQu:                                          [ platforms.x86 ] # vendored C++ library needs i686/x86_64
+  hs-swisstable-hashtables-class:               [ platforms.x86_64 ] # depends on swisstable, which Needs AVX2
+  htune:                                        [ platforms.linux ] # depends on alsa-pcm
+  hw-prim-bits:                                 [ platforms.x86 ] # x86 assembler
+  inline-asm:                                   [ platforms.x86 ] # x86 assembler
+  jsaddle-wkwebview:                            [ platforms.darwin ]
+  keid-core:                                    [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-frp-banana:                              [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-geometry:                                [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-render-basic:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-resource-gltf:                           [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-sound-openal:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  keid-ui-dearimgui:                            [ x86_64-linux ] # geomancy (only x86), vulkan (no i686, no darwin, …)
+  kqueue:                                       [ platforms.netbsd, platforms.freebsd, platforms.openbsd, platforms.darwin ]
+  libfuse3:                                     [ platforms.linux ]
+  linux-evdev:                                  [ platforms.linux ]
+  linux-file-extents:                           [ platforms.linux ]
+  linux-inotify:                                [ platforms.linux ]
+  linux-mount:                                  [ platforms.linux ]
+  linux-namespaces:                             [ platforms.linux ]
+  lxc:                                          [ platforms.linux ]
+  memfd:                                        [ platforms.linux ]
+  midi-alsa:                                    [ platforms.linux ] # alsa-core only supported on linux
+  midisurface:                                  [ platforms.linux ] # alsa-core only supported on linux
+  miso-action-logger:                           [ javascript-ghcjs ] # https://github.com/Lermex/miso-action-logger/issues/1
+  miso-examples:                                [ javascript-ghcjs ]
+  OrderedBits:                                  [ platforms.x86 ] # lacks implementations for non-x86: https://github.com/choener/OrderedBits/blob/401cbbe933b1635aa33e8e9b29a4a570b0a8f044/lib/Data/Bits/Ordered.hs#L316
+  reactivity:                                   [ platforms.windows ]
+  reflex-libtelnet:                             [ platforms.linux ] # pkgs.libtelnet only supports linux
+  scat:                                         [ platforms.x86 ] # uses scrypt, which requries x86
+  scrypt:                                       [ platforms.x86 ] # https://github.com/informatikr/scrypt/issues/8
+  seqalign:                                     [ platforms.x86 ] # x86 intrinsics
+  streamed:                                     [ platforms.linux] # alsa-core only supported on linux
+  swisstable:                                   [ platforms.x86_64 ] # Needs AVX2
+  systemd-api:                                  [ platforms.linux ]
+  tasty-papi:                                   [ platforms.linux ] # limited by pkgs.papi
+  tcod-haskell:                                 [ platforms.linux ] # limited by pkgs.libtcod
+  udev:                                         [ platforms.linux ]
+  vty-windows:                                  [ platforms.windows ] # depends on Win32
   Win32-console:                                [ platforms.windows ]
   Win32-dhcp-server:                            [ platforms.windows ]
   Win32-errors:                                 [ platforms.windows ]
   Win32-extras:                                 [ platforms.windows ]
   Win32-junction-point:                         [ platforms.windows ]
   Win32-notify:                                 [ platforms.windows ]
+  Win32:                                        [ platforms.windows ]
   Win32-security:                               [ platforms.windows ]
-  Win32-services-wrapper:                       [ platforms.windows ]
   Win32-services:                               [ platforms.windows ]
-  Win32:                                        [ platforms.windows ]
-  wiringPi:                                     [ aarch64-darwin ]
-  xattr:                                        [ platforms.darwin ]
-  xgboost-haskell:                              [ aarch64-linux, armv7l-linux, platforms.darwin ]
+  Win32-services-wrapper:                       [ platforms.windows ]
   XInput:                                       [ platforms.windows ]
-  xmobar:                                       [ platforms.darwin ]
-  xmonad-extras:                                [ platforms.darwin ]
-  xmonad-volume:                                [ platforms.darwin ]
-  xnobar:                                       [ platforms.darwin ]
   yesod-auth-simple:                            [ platforms.x86 ] # requires scrypt which only supports x86
 # keep-sorted end
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5225f7decc5a..02c4f2655f53 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -1107,7 +1107,7 @@ self: {
       ];
       description = "A binding to a part of the ANSI escape code for the console";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { };
 
@@ -10450,7 +10450,7 @@ self: {
       librarySystemDepends = [ dsound ];
       description = "Partial binding to the Microsoft DirectSound API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { dsound = null; };
 
@@ -17964,7 +17964,7 @@ self: {
       '';
       description = "HFuse is a binding for the Linux FUSE library";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) fuse; };
 
@@ -19784,7 +19784,7 @@ self: {
       ];
       description = "quantitative finance library";
       license = lib.licenses.mit;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { inherit (pkgs) gsl; };
 
@@ -33875,7 +33875,7 @@ self: {
       ];
       description = "Efficient ordered (by popcount) enumeration of bits";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -45129,7 +45129,7 @@ self: {
       ];
       description = "A simple interface to shadow passwords (aka, shadow.h)";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -45806,7 +45806,7 @@ self: {
       ];
       description = "Bindings to the VulkanMemoryAllocator library";
       license = lib.licenses.bsd3;
-      platforms = [
+      badPlatforms = [
         "i686-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -60037,7 +60037,7 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "Bindings to the ALSA simple mixer API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) alsa-lib; };
 
@@ -60073,7 +60073,7 @@ self: {
       libraryPkgconfigDepends = [ alsa-lib ];
       description = "Binding to the ALSA Library API (PCM audio)";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { inherit (pkgs) alsa-lib; };
@@ -60138,7 +60138,7 @@ self: {
       libraryPkgconfigDepends = [ alsa-lib ];
       description = "Binding to the ALSA Library API (MIDI sequencer)";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { inherit (pkgs) alsa-lib; };
@@ -96294,7 +96294,7 @@ self: {
       ];
       description = "Create status bar menus for macOS from executables";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
       mainProgram = "barbly";
     }
   ) { };
@@ -105006,7 +105006,7 @@ self: {
       ];
       description = "parport bindings";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -109186,7 +109186,7 @@ self: {
       ];
       description = "BLAKE3 hashing algorithm";
       license = lib.licenses.asl20;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -117090,7 +117090,7 @@ self: {
       ];
       description = "Bindings to the btrfs API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -119942,7 +119942,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Patch byte-representable data in a bytestream";
       license = lib.licenses.mit;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "bytepatch";
       maintainers = [ lib.maintainers.raehik ];
@@ -164731,7 +164731,7 @@ self: {
       ];
       description = "Binding for the cpuid machine instruction on x86 compatible processors";
       license = lib.licenses.gpl2Only;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -164811,7 +164811,7 @@ self: {
       testPkgconfigDepends = [ python3 ];
       description = "Bindings for libpython";
       license = lib.licenses.gpl3Only;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
       maintainers = [ lib.maintainers.sheepforce ];
     }
   ) { inherit (pkgs) python3; };
@@ -165922,7 +165922,7 @@ self: {
       ];
       description = "crc32c";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -173507,7 +173507,7 @@ self: {
           ];
           description = "A raw binding for the directX 11";
           license = lib.licenses.mit;
-          badPlatforms = lib.platforms.windows;
+          platforms = lib.platforms.windows;
         }
       )
       {
@@ -205115,7 +205115,7 @@ self: {
       ];
       description = "Backend for a binding to the Microsoft DirectX 9 API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { };
 
@@ -205139,7 +205139,7 @@ self: {
       librarySystemDepends = [ d3d9 ];
       description = "A binding to the Microsoft DirectX 9 API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { d3d9 = null; };
 
@@ -205165,7 +205165,7 @@ self: {
       librarySystemDepends = [ d3dx9 ];
       description = "A binding to the Microsoft DirectX 9 D3DX API";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { d3dx9 = null; };
 
@@ -216261,7 +216261,7 @@ self: {
       ];
       description = "Test framework with virtual network using Linux namespaces";
       license = lib.licenses.gpl3Only;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       mainProgram = "erebos-tester";
     }
   ) { };
@@ -219465,7 +219465,7 @@ self: {
       ];
       description = "Bindings to libevdev";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { inherit (pkgs) libevdev; };
 
@@ -219503,7 +219503,7 @@ self: {
       ];
       description = "Bridge for working with evdev and streamly";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -255351,7 +255351,7 @@ self: {
       ];
       description = "Geometry and matrix manipulation";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -255373,7 +255373,7 @@ self: {
       ];
       description = "Geometry and matrix manipulation";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -261232,7 +261232,7 @@ self: {
       sha256 = "1cff0sgcwdas30dgxg9mdab5rk0s1v2qkkb9cr47dl3d5wmc4add";
       description = "base library for GHCJS";
       license = lib.licenses.mit;
-      badPlatforms = [ "javascript-ghcjs" ];
+      platforms = [ "javascript-ghcjs" ];
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -261364,7 +261364,7 @@ self: {
       sha256 = "1k62w5czg544ias8q2kvhp8qnlafzisgx1p0gq8d2kh662w99kcg";
       description = "DOM library using JSFFI and GHCJS";
       license = lib.licenses.mit;
-      badPlatforms = [ "javascript-ghcjs" ];
+      platforms = [ "javascript-ghcjs" ];
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -264387,7 +264387,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk3 ];
       description = "GtkosxApplication bindings";
       license = lib.licenses.lgpl21Only;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk3; };
 
@@ -285469,7 +285469,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk2 ];
       description = "Bindings for the Gtk/OS X integration library";
       license = lib.licenses.lgpl21Only;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk2; };
 
@@ -286099,7 +286099,7 @@ self: {
       libraryPkgconfigDepends = [ gtk-mac-integration-gtk3 ];
       description = "Bindings for the Gtk/OS X integration library";
       license = lib.licenses.lgpl21Only;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) gtk-mac-integration-gtk3; };
 
@@ -293670,7 +293670,7 @@ self: {
       ];
       description = "Integration between Halide and JuicyPixels";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -293759,7 +293759,7 @@ self: {
       ];
       description = "Haskell bindings to Halide";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -313298,7 +313298,7 @@ self: {
       ];
       description = "A command line tool to compute BLAKE3 hashes";
       license = lib.licenses.agpl3Only;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
       mainProgram = "hb3sum";
     }
   ) { };
@@ -337667,7 +337667,7 @@ self: {
       ];
       description = "DirectSound extension (Windows) for the Hommage sound library";
       license = "GPL";
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { };
 
@@ -341491,7 +341491,7 @@ self: {
       librarySystemDepends = [ papi ];
       description = "Binding for the PAPI library";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -346604,7 +346604,7 @@ self: {
       ];
       description = "Data.HashTable.Class instance definition for Data.HashTable.ST.Swiss";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86_64;
+      platforms = lib.platforms.x86_64;
     }
   ) { };
 
@@ -350708,7 +350708,7 @@ self: {
           libraryPkgconfigDepends = [ gsl ];
           description = "Signal processing and EEG data analysis";
           license = lib.licenses.bsd3;
-          badPlatforms = lib.platforms.x86;
+          platforms = lib.platforms.x86;
         }
       )
       {
@@ -362077,7 +362077,7 @@ self: {
       ];
       description = "harmonic analyser and tuner for musical instruments";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "htune";
       broken = true;
@@ -366232,7 +366232,7 @@ self: {
       ];
       description = "Primitive support for bit manipulation";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "hw-prim-bits-exe";
       broken = true;
@@ -377617,7 +377617,7 @@ self: {
       ];
       description = "Inline some Assembly in ur Haskell!";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -390059,7 +390059,7 @@ self: {
       sha256 = "1icj9cll7ifrharpngwhzgfyxixckd6viwk94f8wmqbf4yyyfsmv";
       description = "Interface for JavaScript that works with GHCJS and GHC";
       license = lib.licenses.mit;
-      badPlatforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -397834,7 +397834,7 @@ self: {
       ];
       description = "Core parts of Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -397868,7 +397868,7 @@ self: {
       ];
       description = "Reactive Banana integration for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -397898,7 +397898,7 @@ self: {
       ];
       description = "Geometry primitives for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -397955,7 +397955,7 @@ self: {
       ];
       description = "Basic rendering programs for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -397991,7 +397991,7 @@ self: {
       ];
       description = "GLTF loader for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -398019,7 +398019,7 @@ self: {
       ];
       description = "OpenAL sound system for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
     }
   ) { };
 
@@ -398063,7 +398063,7 @@ self: {
       ];
       description = "DearImGui elements for Keid engine";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" ];
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -401006,7 +401006,7 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "A binding to the kqueue event library";
       license = lib.licenses.bsd3;
-      badPlatforms =
+      platforms =
         lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
     }
   ) { };
@@ -414491,7 +414491,7 @@ self: {
       ];
       description = "A Haskell binding for libfuse-3.x";
       license = lib.licenses.mit;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -420168,7 +420168,7 @@ self: {
       ];
       description = "Bindings to Linux evdev input device interface";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -420192,7 +420192,7 @@ self: {
       ];
       description = "Retrieve file fragmentation information under Linux";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420239,7 +420239,7 @@ self: {
       ];
       description = "Thinner binding to the Linux Kernel's inotify interface";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420282,7 +420282,7 @@ self: {
       ];
       description = "Mount and unmount filesystems";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -420304,7 +420304,7 @@ self: {
       ];
       description = "Work with linux namespaces: create new or enter existing ones";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
@@ -420327,7 +420327,7 @@ self: {
       ];
       description = "Work with linux namespaces: create new or enter existing ones";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.alexfmpe ];
     }
@@ -430769,7 +430769,7 @@ self: {
       ];
       description = "High level Haskell bindings to LXC (Linux containers)";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -441783,7 +441783,7 @@ self: {
       ];
       description = "Open temporary anonymous Linux file handles";
       license = lib.licenses.asl20;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -445192,7 +445192,7 @@ self: {
       ];
       description = "Convert between datatypes of the midi and the alsa packages";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { };
@@ -445411,7 +445411,7 @@ self: {
       ];
       description = "A control midi surface";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "midisurface";
       broken = true;
@@ -448455,7 +448455,7 @@ self: {
       ];
       description = "Miso state transition logger";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "javascript-ghcjs" ];
+      platforms = [ "javascript-ghcjs" ];
     }
   ) { };
 
@@ -448469,7 +448469,7 @@ self: {
       isExecutable = true;
       description = "A tasty Haskell front-end web framework";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "javascript-ghcjs" ];
+      platforms = [ "javascript-ghcjs" ];
     }
   ) { };
 
@@ -556106,7 +556106,7 @@ self: {
       ];
       description = "An alternate implementation of push-pull FRP";
       license = "GPL";
-      badPlatforms = lib.platforms.windows;
+      platforms = lib.platforms.windows;
     }
   ) { };
 
@@ -560991,7 +560991,7 @@ self: {
       ];
       description = "Reflex bindings for libtelnet";
       license = lib.licenses.gpl3Plus;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
     }
   ) { };
 
@@ -583537,7 +583537,7 @@ self: {
       ];
       description = "Generates unique passwords for various websites from a single password";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
       mainProgram = "scat";
     }
   ) { };
@@ -586435,7 +586435,7 @@ self: {
       ];
       description = "Stronger password hashing via sequential memory-hard functions";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -590518,7 +590518,7 @@ self: {
       ];
       description = "Sequence Alignment";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.x86;
+      platforms = lib.platforms.x86;
     }
   ) { };
 
@@ -634705,7 +634705,7 @@ self: {
       ];
       description = "Programmatically edit MIDI event streams via ALSA";
       license = lib.licenses.bsd3;
-      badPlatforms = lib.platforms.linux;
+      platforms = lib.platforms.linux;
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
@@ -648151,7 +648151,7 @@ self: {
       ];
       description = "Control synthesizer effects via ALSA/MIDI";
       license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { };
@@ -650207,7 +650207,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A desktop bar similar to xmobar, but with more GUI";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       mainProgram = "taffybar";
       maintainers = [ lib.maintainers.rvl ];
     }
@@ -660037,7 +660037,7 @@ self: {
           ];
           description = "Terminal emulator configurable in Haskell";
           license = lib.licenses.bsd3;
-          platforms = lib.platforms.darwin;
+          badPlatforms = lib.platforms.darwin;
           mainProgram = "termonad";
           maintainers = [ lib.maintainers.cdepillabout ];
         }
@@ -674465,7 +674465,7 @@ self: {
           ];
           description = "FFI bindings to libtokyotyrant";
           license = lib.licenses.bsd3;
-          platforms = lib.platforms.darwin;
+          badPlatforms = lib.platforms.darwin;
           hydraPlatforms = lib.platforms.none;
           broken = true;
         }
@@ -683802,7 +683802,7 @@ self: {
       ];
       description = "Simple 2D Game Engine";
       license = lib.licenses.zlib;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       mainProgram = "example";
     }
   ) { };
@@ -702458,7 +702458,7 @@ self: {
       ];
       description = "An intermediate language for Hoare logic style verification";
       license = lib.licenses.asl20;
-      platforms = [ "aarch64-linux" ];
+      badPlatforms = [ "aarch64-linux" ];
     }
   ) { };
 
@@ -705245,7 +705245,7 @@ self: {
           ];
           description = "Bindings to VRPN";
           license = lib.licenses.mit;
-          platforms = lib.platforms.darwin;
+          badPlatforms = lib.platforms.darwin;
           mainProgram = "test-vrpn";
         }
       )
@@ -705830,7 +705830,7 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Bindings to the Vulkan graphics API";
       license = lib.licenses.bsd3;
-      platforms = [
+      badPlatforms = [
         "i686-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -705907,7 +705907,7 @@ self: {
       ];
       description = "Utils for the vulkan package";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -715555,7 +715555,7 @@ self: {
       libraryPkgconfigDepends = [ webkitgtk_4_0 ];
       description = "JavaScriptCore FFI from webkitgtk";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) webkitgtk_4_0; };
 
@@ -719064,7 +719064,7 @@ self: {
       executableHaskellDepends = [ base ];
       description = "Access GPIO pins on Raspberry Pi via wiringPi library";
       license = lib.licenses.bsd3;
-      platforms = [ "aarch64-darwin" ];
+      badPlatforms = [ "aarch64-darwin" ];
     }
   ) { };
 
@@ -724129,7 +724129,7 @@ self: {
       ];
       description = "Haskell extended file attributes interface";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { inherit (pkgs) attr; };
 
@@ -724746,7 +724746,7 @@ self: {
       executableSystemDepends = [ xgboost ];
       description = "XGBoost library for Haskell";
       license = lib.licenses.mit;
-      platforms = [
+      badPlatforms = [
         "aarch64-linux"
         "armv7l-linux"
       ] ++ lib.platforms.darwin;
@@ -727722,7 +727722,7 @@ self: {
           ];
           description = "A Minimalistic Text Based Status Bar";
           license = lib.licenses.bsd3;
-          platforms = lib.platforms.darwin;
+          badPlatforms = lib.platforms.darwin;
           mainProgram = "xmobar";
         }
       )
@@ -728127,7 +728127,7 @@ self: {
       ];
       description = "Third party extensions for xmonad with wacky dependencies";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
       maintainers = [ lib.maintainers.slotThe ];
     }
   ) { };
@@ -728282,7 +728282,7 @@ self: {
       ];
       description = "XMonad volume controls";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { };
 
@@ -728419,7 +728419,7 @@ self: {
       doHaddock = false;
       description = "Text-based notification server for XMobar";
       license = lib.licenses.bsd3;
-      platforms = lib.platforms.darwin;
+      badPlatforms = lib.platforms.darwin;
     }
   ) { };
 
