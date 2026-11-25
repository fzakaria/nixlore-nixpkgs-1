From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: migrate to by-name, use kdePackages scope
Date: Wed, 25 Nov 2026 22:36:37 +0000
Message-ID: <593325.patch.da461930f902@nixpkgs.nixlore.dev>
In-Reply-To: <593325@nixpkgs.nixlore.dev>
References: <593325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593325/commits/da461930f90285f6ce7fcc9444f7cc6aafd1d932
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-desktop/default.nix     |  91 -------
 ...telegram-desktop-macos-widget-helper.patch | 249 ------------------
 .../telegram/telegram-desktop/tg_owt.nix      | 104 --------
 .../telegram/telegram-desktop/unwrapped.nix   | 193 --------------
 pkgs/by-name/te/telegram-desktop/package.nix  |  86 ++++++
 ...telegram-desktop-macos-widget-helper.patch | 249 ++++++++++++++++++
 pkgs/by-name/te/telegram-desktop/tg_owt.nix   | 104 ++++++++
 .../by-name/te/telegram-desktop/unwrapped.nix | 189 +++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 9 files changed, 628 insertions(+), 641 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-macos-widget-helper.patch
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/package.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/telegram-desktop-macos-widget-helper.patch
 create mode 100644 pkgs/by-name/te/telegram-desktop/tg_owt.nix
 create mode 100644 pkgs/by-name/te/telegram-desktop/unwrapped.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
deleted file mode 100644
index b0fe18517081..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  callPackage,
-  lib,
-  stdenv,
-  pname ? "telegram-desktop",
-  unwrapped ? callPackage ./unwrapped.nix { inherit stdenv; },
-  qtbase,
-  qtimageformats,
-  qtsvg,
-  qtwayland,
-  kimageformats,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-  enchant_2,
-  geoclue2,
-  glib-networking,
-  webkitgtk_4_1,
-  libpulseaudio,
-  withWebkit ? true,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
-  inherit (finalAttrs.unwrapped)
-    version
-    meta
-    passthru
-    stripExclude
-    ;
-
-  inherit unwrapped;
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals withWebkit [
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    qtbase
-    qtimageformats
-    qtsvg
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    kimageformats
-    qtwayland
-  ]
-  ++ lib.optionals withWebkit [
-    glib-networking
-  ];
-
-  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath (
-      [
-        geoclue2
-        enchant_2
-        libpulseaudio
-      ]
-      ++ lib.optionals withWebkit [
-        webkitgtk_4_1
-      ]
-    ))
-  ];
-
-  dontUnpack = true;
-  dontWrapGApps = true;
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    runHook preInstall
-    cp -r "$unwrapped" "$out"
-    runHook postInstall
-  '';
-
-  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withWebkit) ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postFixup =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
-      substituteInPlace $out/share/dbus-1/services/* \
-        --replace-fail "$unwrapped" "$out"
-    '';
-})
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-macos-widget-helper.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-macos-widget-helper.patch
deleted file mode 100644
index 96b9f3655ef1..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-macos-widget-helper.patch
+++ /dev/null
@@ -1,249 +0,0 @@
-From 2076fb3173ca7727f5394338827fdfca3c034790 Mon Sep 17 00:00:00 2001
-From: Ilya Fedin <fedin-ilja2010@ya.ru>
-Date: Mon, 7 Dec 2026 10:33:36 +0400
-Subject: [PATCH] Read the macOS widget helper signature from the Mach-O
-
-nixpkgs' codesign is sigtool, it can only sign and has no --display
----
- Telegram/cmake/widget_helper_identity.py | 170 +++++++++++++++++++----
- 1 file changed, 142 insertions(+), 28 deletions(-)
-
-diff --git a/Telegram/cmake/widget_helper_identity.py b/Telegram/cmake/widget_helper_identity.py
-index e169d5476ab10a..75b2af4628f76c 100644
---- a/Telegram/cmake/widget_helper_identity.py
-+++ b/Telegram/cmake/widget_helper_identity.py
-@@ -25,6 +25,20 @@
- LOAD_LIBRARY_SEARCH_SYSTEM32 = 0x00000800
- SHA256_SIZE = 32
- ELF_MACHINES = {62: 'x86_64', 183: 'aarch64'}
-+MACHO_ARCHITECTURES = {
-+    (0x01000007, 3): 'x86_64',
-+    (0x0100000c, 0): 'arm64',
-+}
-+LC_CODE_SIGNATURE = 0x1d
-+CSMAGIC_EMBEDDED_SIGNATURE = 0xfade0cc0
-+CSMAGIC_CODEDIRECTORY = 0xfade0c02
-+CSMAGIC_EMBEDDED_ENTITLEMENTS = 0xfade7171
-+CSSLOT_CODEDIRECTORIES = (0, 0x1000, 0x1001, 0x1002, 0x1003, 0x1004)
-+CSSLOT_ENTITLEMENTS = 5
-+CS_HASH_PRIORITIES = ((4, 'sha384'), (2, 'sha256'), (3, 'sha256'), (1, 'sha1'))
-+CS_ADHOC = 0x2
-+CS_RUNTIME = 0x10000
-+CDHASH_SIZE = 20
- LITERAL_ESCAPES = {
-     ord('\\'): '\\\\',
-     ord('"'): '\\"',
-@@ -54,6 +68,18 @@ def display(helper, arch=None):
-     return codesign(arguments + [str(helper)]).stderr
- 
- 
-+def parsed_entitlements(data, arch):
-+    try:
-+        parsed = plistlib.loads(data)
-+    except (ValueError, xml.parsers.expat.ExpatError) as error:
-+        raise RuntimeError(
-+            'the ' + arch + ' slice has unreadable entitlements: '
-+            + str(error))
-+    if not isinstance(parsed, dict):
-+        raise RuntimeError('the ' + arch + ' slice has unreadable entitlements')
-+    return parsed
-+
-+
- def entitlements(helper, arch):
-     text = codesign([
-         '--display',
-@@ -64,17 +90,7 @@ def entitlements(helper, arch):
-         arch,
-         str(helper),
-     ]).stdout.strip()
--    if not text:
--        return {}
--    try:
--        parsed = plistlib.loads(text.encode())
--    except (ValueError, xml.parsers.expat.ExpatError) as error:
--        raise RuntimeError(
--            'the ' + arch + ' slice has unreadable entitlements: '
--            + str(error))
--    if not isinstance(parsed, dict):
--        raise RuntimeError('the ' + arch + ' slice has unreadable entitlements')
--    return parsed
-+    return parsed_entitlements(text.encode(), arch) if text else {}
- 
- 
- def expected_entitlements(path):
-@@ -133,8 +149,8 @@ def differences(keys, expected):
-     return found
- 
- 
--def check_entitlements(helper, arch, expected, entitlements_file):
--    found = differences(entitlements(helper, arch), expected)
-+def check_entitlements(arch, keys, expected, entitlements_file):
-+    found = differences(keys, expected)
-     if found:
-         name = 'the ' + arch + ' slice'
-         listed = ', '.join(found)
-@@ -153,14 +169,22 @@ def check_slice(helper, arch, info, expected, entitlements_file):
-         name + ' has no code directory flags')
-     if 'runtime' not in flags.split(','):
-         raise RuntimeError(name + ' has no hardened runtime flag')
--    check_entitlements(helper, arch, expected, entitlements_file)
-+    check_entitlements(
-+        arch,
-+        entitlements(helper, arch),
-+        expected,
-+        entitlements_file)
- 
- 
- def check_staged(helper, entitlements_file):
-     expected = expected_entitlements(entitlements_file)
-     found = architectures(helper)
-     for arch in found:
--        check_entitlements(helper, arch, expected, entitlements_file)
-+        check_entitlements(
-+            arch,
-+            entitlements(helper, arch),
-+            expected,
-+            entitlements_file)
-     return found
- 
- 
-@@ -178,23 +202,113 @@ def check(helper, entitlements_file):
-     return found
- 
- 
-+def macho_slices(image):
-+    if image[:4] == b'\xca\xfe\xba\xbe':
-+        count, = unpack(image, 4, '>I', 'universal header')
-+        found = [
-+            unpack(image, 8 + 20 * index, '>IIII', 'universal header')
-+            for index in range(count)
-+        ]
-+    elif image[:4] == b'\xcf\xfa\xed\xfe':
-+        found = [unpack(image, 4, '<II', 'Mach-O header') + (0, len(image))]
-+    else:
-+        raise RuntimeError('the helper is not a 64-bit Mach-O executable')
-+    if not found:
-+        raise RuntimeError('the helper has no architectures')
-+    result = []
-+    for cpu, subtype, offset, size in found:
-+        arch = MACHO_ARCHITECTURES.get((cpu, subtype & 0xffffff))
-+        if arch is None:
-+            raise RuntimeError(
-+                'the helper has unsupported CPU type 0x%x subtype 0x%x'
-+                % (cpu, subtype))
-+        elif offset + size > len(image):
-+            raise RuntimeError(
-+                'the helper is truncated in its ' + arch + ' slice')
-+        result.append((arch, image[offset:offset + size]))
-+    return result
-+
-+
-+def signature_blobs(image, name):
-+    count, = unpack(image, 16, '<I', 'Mach-O header')
-+    command = 32
-+    for _ in range(count):
-+        kind, length = unpack(image, command, '<II', 'load commands')
-+        if kind == LC_CODE_SIGNATURE:
-+            break
-+        command += length
-+    else:
-+        raise RuntimeError(name + ' is not signed')
-+    start, size = unpack(image, command + 8, '<II', 'load commands')
-+    signature = image[start:start + size]
-+    magic, _, count = unpack(signature, 0, '>III', 'code signature')
-+    if magic != CSMAGIC_EMBEDDED_SIGNATURE:
-+        raise RuntimeError(name + ' has no embedded signature')
-+    blobs = {}
-+    for index in range(count):
-+        slot, offset = unpack(
-+            signature,
-+            12 + 8 * index,
-+            '>II',
-+            'code signature')
-+        magic, length = unpack(signature, offset, '>II', 'code signature')
-+        if offset + length > len(signature):
-+            raise RuntimeError('the helper is truncated in its code signature')
-+        blobs[slot] = (magic, signature[offset:offset + length])
-+    return blobs
-+
-+
-+def signatures(helper):
-+    result = []
-+    for arch, image in macho_slices(helper.read_bytes()):
-+        name = 'the ' + arch + ' slice'
-+        blobs = signature_blobs(image, name)
-+        directories = {}
-+        for slot in CSSLOT_CODEDIRECTORIES:
-+            magic, blob = blobs.get(slot, (None, None))
-+            if magic == CSMAGIC_CODEDIRECTORY:
-+                kind, = unpack(blob, 37, 'B', 'code directory')
-+                directories[kind] = blob
-+        viable = [
-+            (kind, algorithm)
-+            for kind, algorithm in CS_HASH_PRIORITIES
-+            if kind in directories
-+        ]
-+        if not viable:
-+            raise RuntimeError(name + ' has no code directory')
-+        kind, algorithm = viable[0]
-+        directory = directories[kind]
-+        flags, _, ident = unpack(directory, 12, '>III', 'code directory')
-+        end = directory.find(b'\0', ident)
-+        if end < 0:
-+            raise RuntimeError(name + ' has an unterminated identifier')
-+        magic, blob = blobs.get(CSSLOT_ENTITLEMENTS, (None, None))
-+        if blob is None:
-+            keys = {}
-+        elif magic != CSMAGIC_EMBEDDED_ENTITLEMENTS:
-+            raise RuntimeError(name + ' has unreadable entitlements')
-+        else:
-+            keys = parsed_entitlements(blob[8:], arch)
-+        result.append((
-+            arch,
-+            directory[ident:end].decode('utf-8', 'replace'),
-+            flags,
-+            hashlib.new(algorithm, directory).hexdigest()[:2 * CDHASH_SIZE],
-+            keys))
-+    return result
-+
-+
- def cdhashes(helper, identifier, expected, entitlements_file):
-     digests = []
--    for arch in architectures(helper):
-+    for arch, signed, flags, digest, keys in signatures(helper):
-         name = 'the ' + arch + ' slice'
--        info = display(helper, arch)
--        if not re.search(r'^Signature=adhoc$', info, re.MULTILINE):
-+        if not flags & CS_ADHOC:
-             raise RuntimeError(name + ' is not signed ad-hoc')
--        if identifier is not None:
--            find(
--                '^Identifier=(' + re.escape(identifier) + ')$',
--                info,
--                name + ' has no identifier ' + identifier)
--        check_slice(helper, arch, info, expected, entitlements_file)
--        digest = find(
--            r'^CDHash=([0-9a-f]{40})$',
--            info,
--            name + ' has no CDHash')
-+        elif identifier is not None and signed != identifier:
-+            raise RuntimeError(name + ' has no identifier ' + identifier)
-+        elif not flags & CS_RUNTIME:
-+            raise RuntimeError(name + ' has no hardened runtime flag')
-+        check_entitlements(arch, keys, expected, entitlements_file)
-         digests.append((arch, digest))
-     return digests
-
-diff --git a/Telegram/cmake/telegram_widget_helper.cmake b/Telegram/cmake/telegram_widget_helper.cmake
-index fa64430..7582fbc 100644
---- a/Telegram/cmake/telegram_widget_helper.cmake
-+++ b/Telegram/cmake/telegram_widget_helper.cmake
-@@ -124,6 +124,8 @@ if (WIN32)
- elseif (APPLE)
-     include(cmake/widget_helper_hardening.cmake)
-
-+    target_link_options(TelegramWidgetHelper PRIVATE "LINKER:-dead_strip_dylibs")
-+
-     set_target_properties(TelegramWidgetHelper PROPERTIES
-         RUNTIME_OUTPUT_DIRECTORY ${output_folder}
-         XCODE_ATTRIBUTE_CODE_SIGNING_ALLOWED NO
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
deleted file mode 100644
index 4a0d6370717b..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  ninja,
-  python3,
-  dav1d,
-  libjpeg,
-  openssl,
-  libopus,
-  ffmpeg,
-  openh264,
-  libvpx,
-  libx11,
-  libxtst,
-  libxcomposite,
-  libxdamage,
-  libxext,
-  libxrender,
-  libxrandr,
-  libxi,
-  glib,
-  abseil-cpp,
-  pipewire,
-  libgbm,
-  libdrm,
-  libGL,
-  apple-sdk_15,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "tg_owt";
-  version = "0-unstable-2026-12-09";
-
-  src = fetchFromGitHub {
-    owner = "desktop-app";
-    repo = "tg_owt";
-    rev = "b0f60203a4348eb4062346a18276170a499f9234";
-    hash = "sha256-5Br3actWZQGU/CRjB41oi7piGkJpUqspjk3Rrw73FjY=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
-      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
-      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
-      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
-      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    ninja
-    python3
-  ];
-
-  propagatedBuildInputs = [
-    dav1d
-    libjpeg
-    openssl
-    libopus
-    ffmpeg
-    openh264
-    libvpx
-    abseil-cpp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    libxtst
-    libxcomposite
-    libxdamage
-    libxext
-    libxrender
-    libxrandr
-    libxi
-    glib
-    pipewire
-    libgbm
-    libdrm
-    libGL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-  ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fork of Google's webrtc library for telegram-desktop";
-    homepage = "https://github.com/desktop-app/tg_owt";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ oxalica ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
deleted file mode 100644
index 30d432f21b20..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ /dev/null
@@ -1,193 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  callPackage,
-  rustPlatform,
-  cargo,
-  rustc,
-  pkg-config,
-  cmake,
-  ninja,
-  python3,
-  qtshadertools,
-  tdlib,
-  tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
-  qtbase,
-  qtsvg,
-  qtwayland,
-  kcoreaddons,
-  lz4,
-  xxhash,
-  ffmpeg,
-  protobuf,
-  openal-soft,
-  minizip-ng-compat,
-  range-v3,
-  tl-expected,
-  hunspell,
-  gobject-introspection,
-  rnnoise,
-  microsoft-gsl,
-  boost,
-  pango,
-  libpulseaudio,
-  tlottie,
-  tinyasr,
-  tinylid,
-  tmath,
-  tmarkdown,
-  libfido2,
-  libavif,
-  libheif,
-  libjxl,
-  libicns,
-  wallet-engine,
-  apple-sdk_15,
-  swift,
-  darwin,
-  nix-update-script,
-}:
-
-# Main reference:
-# - This package was originally based on the Arch package but all patches are now upstreamed:
-#   https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop
-# Other references that could be useful:
-# - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
-# - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "telegram-desktop-unwrapped";
-  version = "7.5.3";
-
-  src = fetchFromGitHub {
-    owner = "telegramdesktop";
-    repo = "tdesktop";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-/Kc6dHcjPkqWPBQZXca78bcSANC2BXY+Jcw3/pM4H9M=";
-  };
-
-  patches = [
-    ./telegram-desktop-macos-widget-helper.patch
-  ];
-
-  cargoRoot = "Telegram/ThirdParty/twidget/rust";
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      cargoRoot
-      ;
-    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
-  };
-
-  postPatch = ''
-    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
-     --replace-warn 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' 'COMMAND true' \
-     --replace-warn 'COMMAND xcrun swift-stdlib-tool'                'COMMAND true'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cargo
-    rustc
-    rustPlatform.cargoSetupHook
-    cmake
-    ninja
-    python3
-    qtshadertools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gobject-introspection
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    swift
-    darwin.sigtool
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    lz4
-    xxhash
-    ffmpeg
-    openal-soft
-    minizip-ng-compat
-    range-v3
-    tl-expected
-    rnnoise
-    tg_owt
-    microsoft-gsl
-    boost
-    libfido2
-    (tdlib.override { tde2eOnly = true; })
-    tlottie
-    tinyasr
-    tinylid
-    tmath
-    tmarkdown
-    wallet-engine
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    protobuf
-    qtwayland
-    kcoreaddons
-    hunspell
-    pango
-    libpulseaudio
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-    libicns
-    libavif
-    libheif
-    libjxl
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    # We're allowed to used the API ID of the Snap package:
-    (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
-    (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)
-  ];
-
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r ${finalAttrs.meta.mainProgram}.app $out/Applications
-    ln -sr $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
-
-    runHook postInstall
-  '';
-
-  stripExclude = lib.optionals stdenv.hostPlatform.isDarwin [
-    "TelegramWidgetHelper"
-  ];
-
-  passthru = {
-    inherit tg_owt;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Telegram Desktop messaging app";
-    longDescription = ''
-      Desktop client for the Telegram messenger, based on the Telegram API and
-      the MTProto secure protocol.
-    '';
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    homepage = "https://desktop.telegram.org/";
-    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ nickcao ];
-    mainProgram = "Telegram";
-  };
-})
diff --git a/pkgs/by-name/te/telegram-desktop/package.nix b/pkgs/by-name/te/telegram-desktop/package.nix
new file mode 100644
index 000000000000..8f7cd7bf5563
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/package.nix
@@ -0,0 +1,86 @@
+{
+  callPackage,
+  lib,
+  stdenv,
+  pname ? "telegram-desktop",
+  unwrapped ? callPackage ./unwrapped.nix { inherit stdenv; },
+  kdePackages,
+  wrapGAppsHook3,
+  enchant_2,
+  geoclue2,
+  glib-networking,
+  webkitgtk_4_1,
+  libpulseaudio,
+  withWebkit ? true,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (finalAttrs.unwrapped)
+    version
+    meta
+    passthru
+    stripExclude
+    ;
+
+  inherit unwrapped;
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optionals withWebkit [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtimageformats
+    kdePackages.qtsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    kdePackages.kimageformats
+    kdePackages.qtwayland
+  ]
+  ++ lib.optionals withWebkit [
+    glib-networking
+  ];
+
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath (
+      [
+        geoclue2
+        enchant_2
+        libpulseaudio
+      ]
+      ++ lib.optionals withWebkit [
+        webkitgtk_4_1
+      ]
+    ))
+  ];
+
+  dontUnpack = true;
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r "$unwrapped" "$out"
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withWebkit) ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
+      substituteInPlace $out/share/dbus-1/services/* \
+        --replace-fail "$unwrapped" "$out"
+    '';
+})
diff --git a/pkgs/by-name/te/telegram-desktop/telegram-desktop-macos-widget-helper.patch b/pkgs/by-name/te/telegram-desktop/telegram-desktop-macos-widget-helper.patch
new file mode 100644
index 000000000000..96b9f3655ef1
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/telegram-desktop-macos-widget-helper.patch
@@ -0,0 +1,249 @@
+From 2076fb3173ca7727f5394338827fdfca3c034790 Mon Sep 17 00:00:00 2001
+From: Ilya Fedin <fedin-ilja2010@ya.ru>
+Date: Mon, 7 Dec 2026 10:33:36 +0400
+Subject: [PATCH] Read the macOS widget helper signature from the Mach-O
+
+nixpkgs' codesign is sigtool, it can only sign and has no --display
+---
+ Telegram/cmake/widget_helper_identity.py | 170 +++++++++++++++++++----
+ 1 file changed, 142 insertions(+), 28 deletions(-)
+
+diff --git a/Telegram/cmake/widget_helper_identity.py b/Telegram/cmake/widget_helper_identity.py
+index e169d5476ab10a..75b2af4628f76c 100644
+--- a/Telegram/cmake/widget_helper_identity.py
++++ b/Telegram/cmake/widget_helper_identity.py
+@@ -25,6 +25,20 @@
+ LOAD_LIBRARY_SEARCH_SYSTEM32 = 0x00000800
+ SHA256_SIZE = 32
+ ELF_MACHINES = {62: 'x86_64', 183: 'aarch64'}
++MACHO_ARCHITECTURES = {
++    (0x01000007, 3): 'x86_64',
++    (0x0100000c, 0): 'arm64',
++}
++LC_CODE_SIGNATURE = 0x1d
++CSMAGIC_EMBEDDED_SIGNATURE = 0xfade0cc0
++CSMAGIC_CODEDIRECTORY = 0xfade0c02
++CSMAGIC_EMBEDDED_ENTITLEMENTS = 0xfade7171
++CSSLOT_CODEDIRECTORIES = (0, 0x1000, 0x1001, 0x1002, 0x1003, 0x1004)
++CSSLOT_ENTITLEMENTS = 5
++CS_HASH_PRIORITIES = ((4, 'sha384'), (2, 'sha256'), (3, 'sha256'), (1, 'sha1'))
++CS_ADHOC = 0x2
++CS_RUNTIME = 0x10000
++CDHASH_SIZE = 20
+ LITERAL_ESCAPES = {
+     ord('\\'): '\\\\',
+     ord('"'): '\\"',
+@@ -54,6 +68,18 @@ def display(helper, arch=None):
+     return codesign(arguments + [str(helper)]).stderr
+ 
+ 
++def parsed_entitlements(data, arch):
++    try:
++        parsed = plistlib.loads(data)
++    except (ValueError, xml.parsers.expat.ExpatError) as error:
++        raise RuntimeError(
++            'the ' + arch + ' slice has unreadable entitlements: '
++            + str(error))
++    if not isinstance(parsed, dict):
++        raise RuntimeError('the ' + arch + ' slice has unreadable entitlements')
++    return parsed
++
++
+ def entitlements(helper, arch):
+     text = codesign([
+         '--display',
+@@ -64,17 +90,7 @@ def entitlements(helper, arch):
+         arch,
+         str(helper),
+     ]).stdout.strip()
+-    if not text:
+-        return {}
+-    try:
+-        parsed = plistlib.loads(text.encode())
+-    except (ValueError, xml.parsers.expat.ExpatError) as error:
+-        raise RuntimeError(
+-            'the ' + arch + ' slice has unreadable entitlements: '
+-            + str(error))
+-    if not isinstance(parsed, dict):
+-        raise RuntimeError('the ' + arch + ' slice has unreadable entitlements')
+-    return parsed
++    return parsed_entitlements(text.encode(), arch) if text else {}
+ 
+ 
+ def expected_entitlements(path):
+@@ -133,8 +149,8 @@ def differences(keys, expected):
+     return found
+ 
+ 
+-def check_entitlements(helper, arch, expected, entitlements_file):
+-    found = differences(entitlements(helper, arch), expected)
++def check_entitlements(arch, keys, expected, entitlements_file):
++    found = differences(keys, expected)
+     if found:
+         name = 'the ' + arch + ' slice'
+         listed = ', '.join(found)
+@@ -153,14 +169,22 @@ def check_slice(helper, arch, info, expected, entitlements_file):
+         name + ' has no code directory flags')
+     if 'runtime' not in flags.split(','):
+         raise RuntimeError(name + ' has no hardened runtime flag')
+-    check_entitlements(helper, arch, expected, entitlements_file)
++    check_entitlements(
++        arch,
++        entitlements(helper, arch),
++        expected,
++        entitlements_file)
+ 
+ 
+ def check_staged(helper, entitlements_file):
+     expected = expected_entitlements(entitlements_file)
+     found = architectures(helper)
+     for arch in found:
+-        check_entitlements(helper, arch, expected, entitlements_file)
++        check_entitlements(
++            arch,
++            entitlements(helper, arch),
++            expected,
++            entitlements_file)
+     return found
+ 
+ 
+@@ -178,23 +202,113 @@ def check(helper, entitlements_file):
+     return found
+ 
+ 
++def macho_slices(image):
++    if image[:4] == b'\xca\xfe\xba\xbe':
++        count, = unpack(image, 4, '>I', 'universal header')
++        found = [
++            unpack(image, 8 + 20 * index, '>IIII', 'universal header')
++            for index in range(count)
++        ]
++    elif image[:4] == b'\xcf\xfa\xed\xfe':
++        found = [unpack(image, 4, '<II', 'Mach-O header') + (0, len(image))]
++    else:
++        raise RuntimeError('the helper is not a 64-bit Mach-O executable')
++    if not found:
++        raise RuntimeError('the helper has no architectures')
++    result = []
++    for cpu, subtype, offset, size in found:
++        arch = MACHO_ARCHITECTURES.get((cpu, subtype & 0xffffff))
++        if arch is None:
++            raise RuntimeError(
++                'the helper has unsupported CPU type 0x%x subtype 0x%x'
++                % (cpu, subtype))
++        elif offset + size > len(image):
++            raise RuntimeError(
++                'the helper is truncated in its ' + arch + ' slice')
++        result.append((arch, image[offset:offset + size]))
++    return result
++
++
++def signature_blobs(image, name):
++    count, = unpack(image, 16, '<I', 'Mach-O header')
++    command = 32
++    for _ in range(count):
++        kind, length = unpack(image, command, '<II', 'load commands')
++        if kind == LC_CODE_SIGNATURE:
++            break
++        command += length
++    else:
++        raise RuntimeError(name + ' is not signed')
++    start, size = unpack(image, command + 8, '<II', 'load commands')
++    signature = image[start:start + size]
++    magic, _, count = unpack(signature, 0, '>III', 'code signature')
++    if magic != CSMAGIC_EMBEDDED_SIGNATURE:
++        raise RuntimeError(name + ' has no embedded signature')
++    blobs = {}
++    for index in range(count):
++        slot, offset = unpack(
++            signature,
++            12 + 8 * index,
++            '>II',
++            'code signature')
++        magic, length = unpack(signature, offset, '>II', 'code signature')
++        if offset + length > len(signature):
++            raise RuntimeError('the helper is truncated in its code signature')
++        blobs[slot] = (magic, signature[offset:offset + length])
++    return blobs
++
++
++def signatures(helper):
++    result = []
++    for arch, image in macho_slices(helper.read_bytes()):
++        name = 'the ' + arch + ' slice'
++        blobs = signature_blobs(image, name)
++        directories = {}
++        for slot in CSSLOT_CODEDIRECTORIES:
++            magic, blob = blobs.get(slot, (None, None))
++            if magic == CSMAGIC_CODEDIRECTORY:
++                kind, = unpack(blob, 37, 'B', 'code directory')
++                directories[kind] = blob
++        viable = [
++            (kind, algorithm)
++            for kind, algorithm in CS_HASH_PRIORITIES
++            if kind in directories
++        ]
++        if not viable:
++            raise RuntimeError(name + ' has no code directory')
++        kind, algorithm = viable[0]
++        directory = directories[kind]
++        flags, _, ident = unpack(directory, 12, '>III', 'code directory')
++        end = directory.find(b'\0', ident)
++        if end < 0:
++            raise RuntimeError(name + ' has an unterminated identifier')
++        magic, blob = blobs.get(CSSLOT_ENTITLEMENTS, (None, None))
++        if blob is None:
++            keys = {}
++        elif magic != CSMAGIC_EMBEDDED_ENTITLEMENTS:
++            raise RuntimeError(name + ' has unreadable entitlements')
++        else:
++            keys = parsed_entitlements(blob[8:], arch)
++        result.append((
++            arch,
++            directory[ident:end].decode('utf-8', 'replace'),
++            flags,
++            hashlib.new(algorithm, directory).hexdigest()[:2 * CDHASH_SIZE],
++            keys))
++    return result
++
++
+ def cdhashes(helper, identifier, expected, entitlements_file):
+     digests = []
+-    for arch in architectures(helper):
++    for arch, signed, flags, digest, keys in signatures(helper):
+         name = 'the ' + arch + ' slice'
+-        info = display(helper, arch)
+-        if not re.search(r'^Signature=adhoc$', info, re.MULTILINE):
++        if not flags & CS_ADHOC:
+             raise RuntimeError(name + ' is not signed ad-hoc')
+-        if identifier is not None:
+-            find(
+-                '^Identifier=(' + re.escape(identifier) + ')$',
+-                info,
+-                name + ' has no identifier ' + identifier)
+-        check_slice(helper, arch, info, expected, entitlements_file)
+-        digest = find(
+-            r'^CDHash=([0-9a-f]{40})$',
+-            info,
+-            name + ' has no CDHash')
++        elif identifier is not None and signed != identifier:
++            raise RuntimeError(name + ' has no identifier ' + identifier)
++        elif not flags & CS_RUNTIME:
++            raise RuntimeError(name + ' has no hardened runtime flag')
++        check_entitlements(arch, keys, expected, entitlements_file)
+         digests.append((arch, digest))
+     return digests
+
+diff --git a/Telegram/cmake/telegram_widget_helper.cmake b/Telegram/cmake/telegram_widget_helper.cmake
+index fa64430..7582fbc 100644
+--- a/Telegram/cmake/telegram_widget_helper.cmake
++++ b/Telegram/cmake/telegram_widget_helper.cmake
+@@ -124,6 +124,8 @@ if (WIN32)
+ elseif (APPLE)
+     include(cmake/widget_helper_hardening.cmake)
+
++    target_link_options(TelegramWidgetHelper PRIVATE "LINKER:-dead_strip_dylibs")
++
+     set_target_properties(TelegramWidgetHelper PROPERTIES
+         RUNTIME_OUTPUT_DIRECTORY ${output_folder}
+         XCODE_ATTRIBUTE_CODE_SIGNING_ALLOWED NO
diff --git a/pkgs/by-name/te/telegram-desktop/tg_owt.nix b/pkgs/by-name/te/telegram-desktop/tg_owt.nix
new file mode 100644
index 000000000000..4a0d6370717b
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/tg_owt.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  dav1d,
+  libjpeg,
+  openssl,
+  libopus,
+  ffmpeg,
+  openh264,
+  libvpx,
+  libx11,
+  libxtst,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxrender,
+  libxrandr,
+  libxi,
+  glib,
+  abseil-cpp,
+  pipewire,
+  libgbm,
+  libdrm,
+  libGL,
+  apple-sdk_15,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "tg_owt";
+  version = "0-unstable-2026-12-09";
+
+  src = fetchFromGitHub {
+    owner = "desktop-app";
+    repo = "tg_owt";
+    rev = "b0f60203a4348eb4062346a18276170a499f9234";
+    hash = "sha256-5Br3actWZQGU/CRjB41oi7piGkJpUqspjk3Rrw73FjY=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
+      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
+      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
+      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    python3
+  ];
+
+  propagatedBuildInputs = [
+    dav1d
+    libjpeg
+    openssl
+    libopus
+    ffmpeg
+    openh264
+    libvpx
+    abseil-cpp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxtst
+    libxcomposite
+    libxdamage
+    libxext
+    libxrender
+    libxrandr
+    libxi
+    glib
+    pipewire
+    libgbm
+    libdrm
+    libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fork of Google's webrtc library for telegram-desktop";
+    homepage = "https://github.com/desktop-app/tg_owt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ oxalica ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/te/telegram-desktop/unwrapped.nix b/pkgs/by-name/te/telegram-desktop/unwrapped.nix
new file mode 100644
index 000000000000..c334496359e7
--- /dev/null
+++ b/pkgs/by-name/te/telegram-desktop/unwrapped.nix
@@ -0,0 +1,189 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  rustPlatform,
+  cargo,
+  rustc,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  tdlib,
+  tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
+  kdePackages,
+  lz4,
+  xxhash,
+  ffmpeg,
+  protobuf,
+  openal-soft,
+  minizip-ng-compat,
+  range-v3,
+  tl-expected,
+  hunspell,
+  gobject-introspection,
+  rnnoise,
+  microsoft-gsl,
+  boost,
+  pango,
+  libpulseaudio,
+  tlottie,
+  tinyasr,
+  tinylid,
+  tmath,
+  tmarkdown,
+  libfido2,
+  libavif,
+  libheif,
+  libjxl,
+  libicns,
+  wallet-engine,
+  apple-sdk_15,
+  swift,
+  darwin,
+  nix-update-script,
+}:
+
+# Main reference:
+# - This package was originally based on the Arch package but all patches are now upstreamed:
+#   https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop
+# Other references that could be useful:
+# - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
+# - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "telegram-desktop-unwrapped";
+  version = "7.5.3";
+
+  src = fetchFromGitHub {
+    owner = "telegramdesktop";
+    repo = "tdesktop";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-/Kc6dHcjPkqWPBQZXca78bcSANC2BXY+Jcw3/pM4H9M=";
+  };
+
+  patches = [
+    ./telegram-desktop-macos-widget-helper.patch
+  ];
+
+  cargoRoot = "Telegram/ThirdParty/twidget/rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
+  };
+
+  postPatch = ''
+    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
+     --replace-warn 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' 'COMMAND true' \
+     --replace-warn 'COMMAND xcrun swift-stdlib-tool'                'COMMAND true'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    cmake
+    ninja
+    python3
+    kdePackages.qtshadertools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gobject-introspection
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+    darwin.sigtool
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    lz4
+    xxhash
+    ffmpeg
+    openal-soft
+    minizip-ng-compat
+    range-v3
+    tl-expected
+    rnnoise
+    tg_owt
+    microsoft-gsl
+    boost
+    libfido2
+    (tdlib.override { tde2eOnly = true; })
+    tlottie
+    tinyasr
+    tinylid
+    tmath
+    tmarkdown
+    wallet-engine
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    protobuf
+    kdePackages.qtwayland
+    kdePackages.kcoreaddons
+    hunspell
+    pango
+    libpulseaudio
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+    libicns
+    libavif
+    libheif
+    libjxl
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # We're allowed to used the API ID of the Snap package:
+    (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
+    (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)
+  ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r ${finalAttrs.meta.mainProgram}.app $out/Applications
+    ln -sr $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
+
+    runHook postInstall
+  '';
+
+  stripExclude = lib.optionals stdenv.hostPlatform.isDarwin [
+    "TelegramWidgetHelper"
+  ];
+
+  passthru = {
+    inherit tg_owt;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Telegram Desktop messaging app";
+    longDescription = ''
+      Desktop client for the Telegram messenger, based on the Telegram API and
+      the MTProto secure protocol.
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    homepage = "https://desktop.telegram.org/";
+    changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ nickcao ];
+    mainProgram = "Telegram";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a700efc3be2a..3ce41c618544 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8404,10 +8404,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages taffybar;
   };
 
-  telegram-desktop =
-    kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
-      { };
-
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
 
   inherit
