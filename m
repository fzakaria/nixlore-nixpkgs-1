From: "Morgenkaff" <software@morgenkaff.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nanonote: init at 1.4.1
Date: Sat, 20 Jan 2024 11:21:36 +0000
Message-ID: <282307.patch.718242b69167@nixpkgs.nixlore.dev>
In-Reply-To: <282307@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307/commits/718242b69167d9d5f56c0f987979317d5f0457ba
X-GitHub-Login: Morgenkaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/nanonote/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/office/nanonote/default.nix

diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
new file mode 100644
index 000000000000..67b3421d6414
--- /dev/null
+++ b/pkgs/applications/office/nanonote/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, qtbase
+, qttools
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nanonote";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "agateau";
+    repo = "nanonote";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-MsVHu3lAe/aGzFt1xDrsZHzLF1ysjhRUfruypoXEEnU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qttools
+  ];
+
+  buildPhase = ''
+    cmake ..
+  '';
+
+  installPhase = ''
+    make install PREFIX=$out
+  '';
+
+  meta = {
+    description = "A minimalist note taking application";
+    downloadPage = "https://github.com/agateau/nanonote/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/agateau/nanonote";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ morgenkaff ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 663b0dd61601..b005e2c36e31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11392,6 +11392,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
+  nanonote = libsForQt5.callPackage ../applications/office/nanonote { };
+
   notes-up = callPackage ../applications/office/notes-up { };
 
   notify-osd-customizable = callPackage ../applications/misc/notify-osd-customizable { };
