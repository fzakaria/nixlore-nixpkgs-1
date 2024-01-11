From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iina: migrate to by-name
Date: Thu, 11 Jan 2024 15:13:24 +0000
Message-ID: <280297.patch.09ad17efce04@nixpkgs.nixlore.dev>
In-Reply-To: <280297@nixpkgs.nixlore.dev>
References: <280297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280297/commits/09ad17efce04cd196b4621f756b37559ce90d217
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/iina/default.nix | 37 ------------------------
 pkgs/by-name/ii/iina/package.nix         | 37 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/video/iina/default.nix
 create mode 100644 pkgs/by-name/ii/iina/package.nix

diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
deleted file mode 100644
index 59e10dccc750..000000000000
--- a/pkgs/applications/video/iina/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, fetchurl
-, stdenv
-, undmg
-, nix-update-script
-}:
-
-stdenv.mkDerivation rec {
-  pname = "iina";
-  version = "1.3.3";
-
-  src = fetchurl {
-    url = "https://github.com/iina/iina/releases/download/v${version}/IINA.v${version}.dmg";
-    hash = "sha256-Sz9sS+07t32+KcEr9tXQlZKEr7Ace1mjX9caOicIiZE=";
-  };
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = "IINA.app";
-
-  installPhase = ''
-    mkdir -p $out/{bin,Applications/IINA.app}
-    cp -R . "$out/Applications/IINA.app"
-    ln -s "$out/Applications/IINA.app/Contents/MacOS/iina-cli" "$out/bin/iina"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    homepage = "https://iina.io/";
-    description = "The modern media player for macOS";
-    platforms = platforms.darwin;
-    license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ arkivm stepbrobd ];
-  };
-}
diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
new file mode 100644
index 000000000000..59e10dccc750
--- /dev/null
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchurl
+, stdenv
+, undmg
+, nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iina";
+  version = "1.3.3";
+
+  src = fetchurl {
+    url = "https://github.com/iina/iina/releases/download/v${version}/IINA.v${version}.dmg";
+    hash = "sha256-Sz9sS+07t32+KcEr9tXQlZKEr7Ace1mjX9caOicIiZE=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "IINA.app";
+
+  installPhase = ''
+    mkdir -p $out/{bin,Applications/IINA.app}
+    cp -R . "$out/Applications/IINA.app"
+    ln -s "$out/Applications/IINA.app/Contents/MacOS/iina-cli" "$out/bin/iina"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://iina.io/";
+    description = "The modern media player for macOS";
+    platforms = platforms.darwin;
+    license = licenses.gpl3;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ arkivm stepbrobd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5060dac5c43..29c1df7b6f53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5727,8 +5727,6 @@ with pkgs;
 
   ifm = callPackage ../tools/graphics/ifm { };
 
-  iina = callPackage ../applications/video/iina { };
-
   ink = callPackage ../tools/misc/ink { };
 
   inklecate = callPackage ../development/compilers/inklecate { };
