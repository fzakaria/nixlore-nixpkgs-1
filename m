From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maestro: refactor move to pkgs/by-name
Date: Mon, 19 Aug 2024 19:24:02 +0000
Message-ID: <335888.patch.5e8d9db28ae6@nixpkgs.nixlore.dev>
In-Reply-To: <335888@nixpkgs.nixlore.dev>
References: <335888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335888/commits/5e8d9db28ae63f00a760397f04daada94ea3e69c
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix         | 34 +++++++++++++++++++++
 pkgs/development/mobile/maestro/default.nix | 34 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ma/maestro/package.nix
 delete mode 100644 pkgs/development/mobile/maestro/default.nix

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
new file mode 100644
index 000000000000..2b7e22255e19
--- /dev/null
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchurl, unzip, makeWrapper, jre_headless }:
+
+stdenv.mkDerivation rec {
+  pname = "maestro";
+  version = "1.36.0";
+
+  src = fetchurl {
+    url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${version}/maestro.zip";
+    sha256 = "18zffmqz32dfb66yy48z3dl258rlfc8m2r4021hbrbixvk7k3qb7";
+  };
+
+  dontUnpack = true;
+  nativeBuildInputs = [ unzip makeWrapper ];
+
+  installPhase = ''
+    mkdir $out
+    unzip $src -d $out
+    mv $out/maestro/* $out
+    rm -rf $out/maestro
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/maestro --prefix PATH : "${lib.makeBinPath [ jre_headless ]}"
+  '';
+
+  meta = with lib; {
+    description = "Mobile UI Automation tool";
+    homepage = "https://maestro.mobile.dev/";
+    license = licenses.asl20;
+    platforms = lib.platforms.all;
+    changelog = "https://github.com/mobile-dev-inc/maestro/blob/main/CHANGELOG.md";
+    maintainers = with maintainers; [ SubhrajyotiSen ];
+  };
+}
diff --git a/pkgs/development/mobile/maestro/default.nix b/pkgs/development/mobile/maestro/default.nix
deleted file mode 100644
index 2b7e22255e19..000000000000
--- a/pkgs/development/mobile/maestro/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, unzip, makeWrapper, jre_headless }:
-
-stdenv.mkDerivation rec {
-  pname = "maestro";
-  version = "1.36.0";
-
-  src = fetchurl {
-    url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${version}/maestro.zip";
-    sha256 = "18zffmqz32dfb66yy48z3dl258rlfc8m2r4021hbrbixvk7k3qb7";
-  };
-
-  dontUnpack = true;
-  nativeBuildInputs = [ unzip makeWrapper ];
-
-  installPhase = ''
-    mkdir $out
-    unzip $src -d $out
-    mv $out/maestro/* $out
-    rm -rf $out/maestro
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/maestro --prefix PATH : "${lib.makeBinPath [ jre_headless ]}"
-  '';
-
-  meta = with lib; {
-    description = "Mobile UI Automation tool";
-    homepage = "https://maestro.mobile.dev/";
-    license = licenses.asl20;
-    platforms = lib.platforms.all;
-    changelog = "https://github.com/mobile-dev-inc/maestro/blob/main/CHANGELOG.md";
-    maintainers = with maintainers; [ SubhrajyotiSen ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccd435865fad..db77074eeafd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33345,8 +33345,6 @@ with pkgs;
 
   maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
 
-  maestro = callPackage ../development/mobile/maestro { };
-
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
 
   lemurs = callPackage ../applications/display-managers/lemurs { };
