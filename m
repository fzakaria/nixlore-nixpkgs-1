From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tectonic-unwrapped: move to pkgs/by-name
Date: Sun, 16 Feb 2025 08:55:22 +0000
Message-ID: <382520.patch.b9f83c704711@nixpkgs.nixlore.dev>
In-Reply-To: <382520@nixpkgs.nixlore.dev>
References: <382520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382520/commits/b9f83c704711dc3bb8dc2cb09cbdf80db06d9e04
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/te/tectonic-unwrapped/package.nix | 101 ++++++++++++++++++
 pkgs/tools/typesetting/tectonic/default.nix   | 101 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 101 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/te/tectonic-unwrapped/package.nix
 delete mode 100644 pkgs/tools/typesetting/tectonic/default.nix

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
new file mode 100644
index 000000000000..630e351e71b7
--- /dev/null
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -0,0 +1,101 @@
+/*
+  This file provides the `tectonic-unwrapped` package. On the other hand,
+  the `tectonic` package is defined in `../tectonic/package.nix`, by wrapping
+  - [`tectonic-unwrapped`](./package.nix) i.e. this package, and
+  - [`biber-for-tectonic`](../../bi/biber-for-tectonic/package.nix),
+    which provides a compatible version of `biber`.
+*/
+
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+  fontconfig,
+  harfbuzzFull,
+  openssl,
+  pkg-config,
+  icu,
+  fetchpatch2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tectonic";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "tectonic-typesetting";
+    repo = "tectonic";
+    rev = "tectonic@${version}";
+    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/tectonic-typesetting/tectonic/pull/1155
+      name = "1155-fix-endless-reruns-when-generating-bbl";
+      url = "https://github.com/tectonic-typesetting/tectonic/commit/fbb145cd079497b8c88197276f92cb89685b4d54.patch";
+      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
+    })
+  ];
+
+  cargoPatches = [
+    (fetchpatch2 {
+      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
+      name = "1202-fix-build-with-rust-1_80";
+      url = "https://github.com/tectonic-typesetting/tectonic/commit/6b49ca8db40aaca29cb375ce75add3e575558375.patch";
+      hash = "sha256-i1L3XaSuBbsmgOSXIWVqr6EHlHGs8A+6v06kJ3C50sk=";
+    })
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildFeatures = [ "external-harfbuzz" ];
+
+  buildInputs =
+    [
+      icu
+      fontconfig
+      harfbuzzFull
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        ApplicationServices
+        Cocoa
+        Foundation
+      ]
+    );
+
+  postInstall =
+    ''
+      # Makes it possible to automatically use the V2 CLI API
+      ln -s $out/bin/tectonic $out/bin/nextonic
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace dist/appimage/tectonic.desktop \
+        --replace Exec=tectonic Exec=$out/bin/tectonic
+      install -D dist/appimage/tectonic.desktop -t $out/share/applications/
+      install -D dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
+    '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
+    homepage = "https://tectonic-typesetting.github.io/";
+    changelog = "https://github.com/tectonic-typesetting/tectonic/blob/tectonic@${version}/CHANGELOG.md";
+    license = with licenses; [ mit ];
+    mainProgram = "tectonic";
+    maintainers = with maintainers; [
+      lluchs
+      doronbehar
+      bryango
+    ];
+  };
+}
diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
deleted file mode 100644
index dee6f4d59ea1..000000000000
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-/*
-  This file provides the `tectonic-unwrapped` package. On the other hand,
-  the `tectonic` package is defined in `../tectonic/package.nix`, by wrapping
-  - [`tectonic-unwrapped`](./default.nix) i.e. this package, and
-  - [`biber-for-tectonic`](../../bi/biber-for-tectonic/package.nix),
-    which provides a compatible version of `biber`.
-*/
-
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  darwin,
-  fontconfig,
-  harfbuzz,
-  openssl,
-  pkg-config,
-  icu,
-  fetchpatch2,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tectonic";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "tectonic-typesetting";
-    repo = "tectonic";
-    rev = "tectonic@${version}";
-    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/tectonic-typesetting/tectonic/pull/1155
-      name = "1155-fix-endless-reruns-when-generating-bbl";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/fbb145cd079497b8c88197276f92cb89685b4d54.patch";
-      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
-    })
-  ];
-
-  cargoPatches = [
-    (fetchpatch2 {
-      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
-      name = "1202-fix-build-with-rust-1_80";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/6b49ca8db40aaca29cb375ce75add3e575558375.patch";
-      hash = "sha256-i1L3XaSuBbsmgOSXIWVqr6EHlHGs8A+6v06kJ3C50sk=";
-    })
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildFeatures = [ "external-harfbuzz" ];
-
-  buildInputs =
-    [
-      icu
-      fontconfig
-      harfbuzz
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        ApplicationServices
-        Cocoa
-        Foundation
-      ]
-    );
-
-  postInstall =
-    ''
-      # Makes it possible to automatically use the V2 CLI API
-      ln -s $out/bin/tectonic $out/bin/nextonic
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace dist/appimage/tectonic.desktop \
-        --replace Exec=tectonic Exec=$out/bin/tectonic
-      install -D dist/appimage/tectonic.desktop -t $out/share/applications/
-      install -D dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
-    '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
-    homepage = "https://tectonic-typesetting.github.io/";
-    changelog = "https://github.com/tectonic-typesetting/tectonic/blob/tectonic@${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    mainProgram = "tectonic";
-    maintainers = with maintainers; [
-      lluchs
-      doronbehar
-      bryango
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ceb62d3cca09..51f20ece9e3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10681,10 +10681,6 @@ with pkgs;
 
   tclap_1_4 = callPackage ../development/libraries/tclap/1.4.nix { };
 
-  tectonic-unwrapped = callPackage ../tools/typesetting/tectonic {
-    harfbuzz = harfbuzzFull;
-  };
-
   termbench-pro = callPackage ../by-name/te/termbench-pro/package.nix {
     stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_17.stdenv else stdenv;
     fmt = fmt_11;
