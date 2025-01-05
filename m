From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmex: move to pkgs/by-name
Date: Sun, 05 Jan 2025 19:40:39 +0000
Message-ID: <371231.patch.2bfeb89021c5@nixpkgs.nixlore.dev>
In-Reply-To: <371231@nixpkgs.nixlore.dev>
References: <371231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371231/commits/2bfeb89021c53d15c52148a986fa607fade86bb6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mmex/default.nix | 97 -----------------------
 pkgs/by-name/mm/mmex/package.nix          | 97 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  6 --
 3 files changed, 97 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/office/mmex/default.nix
 create mode 100644 pkgs/by-name/mm/mmex/package.nix

diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
deleted file mode 100644
index c45500832f64..000000000000
--- a/pkgs/applications/office/mmex/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  appstream,
-  cmake,
-  fetchpatch,
-  gettext,
-  git,
-  makeWrapper,
-  lsb-release,
-  pkg-config,
-  wrapGAppsHook3,
-  curl,
-  sqlite,
-  wxGTK32,
-  gtk3,
-  darwin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "money-manager-ex";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "moneymanagerex";
-    repo = "moneymanagerex";
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-jV1jW0aFx95JpwzywEVajstnMKVcEtBdvyL7y6OLl+k=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # https://github.com/moneymanagerex/moneymanagerex/pull/6716
-      name = "workaround-appstream-1.0.3.patch";
-      url = "https://github.com/moneymanagerex/moneymanagerex/commit/bb98eab92d95b7315d27f4e59ae59b50587106d8.patch";
-      hash = "sha256-98OyFO2nnGBRTIirxZ3jX1NPvsw5kVT8nsCSSmyfabo=";
-    })
-  ];
-
-  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) ''
-    substituteInPlace 3rd/CMakeLists.txt \
-      --replace "-msse4.2 -maes" ""
-  '';
-
-  nativeBuildInputs =
-    [
-      appstream # for appstreamcli
-      cmake
-      gettext
-      git
-      makeWrapper
-      pkg-config
-      wrapGAppsHook3
-      wxGTK32
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      lsb-release
-    ];
-
-  buildInputs =
-    [
-      curl
-      sqlite
-      wxGTK32
-      gtk3
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.libobjc
-    ];
-
-  strictDeps = true;
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-deprecated-copy"
-      "-Wno-old-style-cast"
-      "-Wno-unused-parameter"
-    ]
-  );
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/{Applications,bin}
-    mv $out/mmex.app $out/Applications
-    makeWrapper $out/{Applications/mmex.app/Contents/MacOS,bin}/mmex
-  '';
-
-  meta = {
-    description = "Easy-to-use personal finance software";
-    homepage = "https://www.moneymanagerex.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
-    mainProgram = "mmex";
-  };
-}
diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
new file mode 100644
index 000000000000..c45500832f64
--- /dev/null
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  appstream,
+  cmake,
+  fetchpatch,
+  gettext,
+  git,
+  makeWrapper,
+  lsb-release,
+  pkg-config,
+  wrapGAppsHook3,
+  curl,
+  sqlite,
+  wxGTK32,
+  gtk3,
+  darwin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "money-manager-ex";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "moneymanagerex";
+    repo = "moneymanagerex";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-jV1jW0aFx95JpwzywEVajstnMKVcEtBdvyL7y6OLl+k=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # https://github.com/moneymanagerex/moneymanagerex/pull/6716
+      name = "workaround-appstream-1.0.3.patch";
+      url = "https://github.com/moneymanagerex/moneymanagerex/commit/bb98eab92d95b7315d27f4e59ae59b50587106d8.patch";
+      hash = "sha256-98OyFO2nnGBRTIirxZ3jX1NPvsw5kVT8nsCSSmyfabo=";
+    })
+  ];
+
+  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace 3rd/CMakeLists.txt \
+      --replace "-msse4.2 -maes" ""
+  '';
+
+  nativeBuildInputs =
+    [
+      appstream # for appstreamcli
+      cmake
+      gettext
+      git
+      makeWrapper
+      pkg-config
+      wrapGAppsHook3
+      wxGTK32
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      lsb-release
+    ];
+
+  buildInputs =
+    [
+      curl
+      sqlite
+      wxGTK32
+      gtk3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.libobjc
+    ];
+
+  strictDeps = true;
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-deprecated-copy"
+      "-Wno-old-style-cast"
+      "-Wno-unused-parameter"
+    ]
+  );
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv $out/mmex.app $out/Applications
+    makeWrapper $out/{Applications/mmex.app/Contents/MacOS,bin}/mmex
+  '';
+
+  meta = {
+    description = "Easy-to-use personal finance software";
+    homepage = "https://www.moneymanagerex.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = with lib.platforms; unix;
+    mainProgram = "mmex";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27be71eb53c4..fde97707851a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14470,12 +14470,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14_unsafe_string;
   };
 
-  mmex = callPackage ../applications/office/mmex {
-    wxGTK32 = wxGTK32.override {
-      withWebKit = true;
-    };
-  };
-
   mmlgui = callPackage ../applications/audio/mmlgui {
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
     libvgm = libvgm.override {
