From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lightning: migrate to by-name
Date: Sat, 10 Feb 2024 13:13:06 +0000
Message-ID: <287768.patch.97e21855ea88@nixpkgs.nixlore.dev>
In-Reply-To: <287768@nixpkgs.nixlore.dev>
References: <287768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287768/commits/97e21855ea88381bd56141412158c6ea46bdcf73
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning/package.nix         | 34 +++++++++++++++++++
 .../libraries/lightning/default.nix           | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/li/lightning/package.nix
 delete mode 100644 pkgs/development/libraries/lightning/default.nix

diff --git a/pkgs/by-name/li/lightning/package.nix b/pkgs/by-name/li/lightning/package.nix
new file mode 100644
index 000000000000..c7a3b31a9032
--- /dev/null
+++ b/pkgs/by-name/li/lightning/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchurl
+, libopcodes
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lightning";
+  version = "2.2.2";
+
+  src = fetchurl {
+    url = "mirror://gnu/lightning/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-CsqCQt6tF9YhF7z8sHjmqeqFbMgXQoE8noOUvM5zs+I=";
+  };
+
+  nativeCheckInputs = [ libopcodes ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/lightning/";
+    description = "Run-time code generation library";
+    longDescription = ''
+      GNU lightning is a library that generates assembly language code at
+      run-time; it is very fast, making it ideal for Just-In-Time compilers, and
+      it abstracts over the target CPU, as it exposes to the clients a
+      standardized RISC instruction set inspired by the MIPS and SPARC chips.
+    '';
+    maintainers = with maintainers; [ AndersonTorres ];
+    license = licenses.lgpl3Plus;
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin; # failing tests
+  };
+})
diff --git a/pkgs/development/libraries/lightning/default.nix b/pkgs/development/libraries/lightning/default.nix
deleted file mode 100644
index c7a3b31a9032..000000000000
--- a/pkgs/development/libraries/lightning/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, libopcodes
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lightning";
-  version = "2.2.2";
-
-  src = fetchurl {
-    url = "mirror://gnu/lightning/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CsqCQt6tF9YhF7z8sHjmqeqFbMgXQoE8noOUvM5zs+I=";
-  };
-
-  nativeCheckInputs = [ libopcodes ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/lightning/";
-    description = "Run-time code generation library";
-    longDescription = ''
-      GNU lightning is a library that generates assembly language code at
-      run-time; it is very fast, making it ideal for Just-In-Time compilers, and
-      it abstracts over the target CPU, as it exposes to the clients a
-      standardized RISC instruction set inspired by the MIPS and SPARC chips.
-    '';
-    maintainers = with maintainers; [ AndersonTorres ];
-    license = licenses.lgpl3Plus;
-    platforms = platforms.unix;
-    broken = stdenv.isDarwin; # failing tests
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 228aa055d364..d69aa1d34a83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23681,8 +23681,6 @@ with pkgs;
 
   libwacom-surface = callPackage ../development/libraries/libwacom/surface.nix { };
 
-  lightning = callPackage ../development/libraries/lightning { };
-
   lightlocker = callPackage ../misc/screensavers/light-locker { };
 
   lightspark = callPackage ../misc/lightspark { };
