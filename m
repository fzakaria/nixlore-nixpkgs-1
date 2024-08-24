From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mawk: migrate to by-name
Date: Sat, 24 Aug 2024 14:00:53 +0000
Message-ID: <337017.patch.767113762974@nixpkgs.nixlore.dev>
In-Reply-To: <337017@nixpkgs.nixlore.dev>
References: <337017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337017/commits/76711376297401a6cfaea0b42a849a058296ecce
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mawk/package.nix | 25 +++++++++++++++++++++++++
 pkgs/tools/text/mawk/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ma/mawk/package.nix
 delete mode 100644 pkgs/tools/text/mawk/default.nix

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
new file mode 100644
index 000000000000..700b20c2178c
--- /dev/null
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchurl, buildPackages }:
+
+stdenv.mkDerivation rec {
+  pname = "mawk";
+  version = "1.3.4-20240622";
+
+  src = fetchurl {
+    urls = [
+      "ftp://ftp.invisible-island.net/mawk/mawk-${version}.tgz"
+      "https://invisible-mirror.net/archives/mawk/mawk-${version}.tgz"
+    ];
+    sha256 = "sha256-TpF+h6ep+692mVeEpLC13A3ZVLl30JgwMPePagexp2U=";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  meta = with lib; {
+    description = "Interpreter for the AWK Programming Language";
+    mainProgram = "mawk";
+    homepage = "https://invisible-island.net/mawk/mawk.html";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ ehmry ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/tools/text/mawk/default.nix b/pkgs/tools/text/mawk/default.nix
deleted file mode 100644
index 700b20c2178c..000000000000
--- a/pkgs/tools/text/mawk/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchurl, buildPackages }:
-
-stdenv.mkDerivation rec {
-  pname = "mawk";
-  version = "1.3.4-20240622";
-
-  src = fetchurl {
-    urls = [
-      "ftp://ftp.invisible-island.net/mawk/mawk-${version}.tgz"
-      "https://invisible-mirror.net/archives/mawk/mawk-${version}.tgz"
-    ];
-    sha256 = "sha256-TpF+h6ep+692mVeEpLC13A3ZVLl30JgwMPePagexp2U=";
-  };
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  meta = with lib; {
-    description = "Interpreter for the AWK Programming Language";
-    mainProgram = "mawk";
-    homepage = "https://invisible-island.net/mawk/mawk.html";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004007fb0b72..e867add95b36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10211,8 +10211,6 @@ with pkgs;
 
   mars-mips = callPackage ../development/tools/mars-mips { };
 
-  mawk = callPackage ../tools/text/mawk { };
-
   mb2md = callPackage ../tools/text/mb2md { };
 
   mbuffer = callPackage ../tools/misc/mbuffer { };
