From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pv: migrate to pkgs/by-name
Date: Sat, 20 Jul 2024 05:59:51 +0000
Message-ID: <328596.patch.4cdf4202b25e@nixpkgs.nixlore.dev>
In-Reply-To: <328596@nixpkgs.nixlore.dev>
References: <328596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328596/commits/4cdf4202b25e1439618d0821413483a86b1aa4c8
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pv/package.nix  | 23 +++++++++++++++++++++++
 pkgs/tools/misc/pv/default.nix  | 23 -----------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/pv/pv/package.nix
 delete mode 100644 pkgs/tools/misc/pv/default.nix

diff --git a/pkgs/by-name/pv/pv/package.nix b/pkgs/by-name/pv/pv/package.nix
new file mode 100644
index 000000000000..309a78c5400c
--- /dev/null
+++ b/pkgs/by-name/pv/pv/package.nix
@@ -0,0 +1,23 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pv";
+  version = "1.8.10";
+
+  src = fetchurl {
+    url = "https://www.ivarch.com/programs/sources/pv-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-1MkMF8/NRKqWuYI3cx5PgR4HHUwgUqaJ0tgeZnH1cbE=";
+  };
+
+  meta = {
+    homepage = "https://www.ivarch.com/programs/pv.shtml";
+    description = "Tool for monitoring the progress of data through a pipeline";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    platforms = lib.platforms.all;
+    mainProgram = "pv";
+  };
+})
diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
deleted file mode 100644
index 309a78c5400c..000000000000
--- a/pkgs/tools/misc/pv/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pv";
-  version = "1.8.10";
-
-  src = fetchurl {
-    url = "https://www.ivarch.com/programs/sources/pv-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-1MkMF8/NRKqWuYI3cx5PgR4HHUwgUqaJ0tgeZnH1cbE=";
-  };
-
-  meta = {
-    homepage = "https://www.ivarch.com/programs/pv.shtml";
-    description = "Tool for monitoring the progress of data through a pipeline";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-    platforms = lib.platforms.all;
-    mainProgram = "pv";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..5433f593d2bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11919,8 +11919,6 @@ with pkgs;
 
   pure-prompt = callPackage ../shells/zsh/pure-prompt { };
 
-  pv = callPackage ../tools/misc/pv { };
-
   pwgen = callPackage ../tools/security/pwgen { };
 
   pwgen-secure = callPackage ../tools/security/pwgen-secure { };
