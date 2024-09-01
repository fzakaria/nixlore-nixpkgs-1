From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: 1.9.9 -> 1.10.0
Date: Sun, 01 Sep 2024 16:32:23 +0000
Message-ID: <338849.patch.47b4f7af8366@nixpkgs.nixlore.dev>
In-Reply-To: <338849@nixpkgs.nixlore.dev>
References: <338849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338849/commits/47b4f7af83665de07d88085f29ee390b99d57e12
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/hedgedoc/hedgedoc/releases/tag/1.10.0

This update contains security fixes for
https://github.com/hedgedoc/hedgedoc/security/advisories/GHSA-pjf2-269h-cx7p,
a 6.5 (moderate) severity network exploit.

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/servers/web-apps/hedgedoc/default.nix    |  8 +++---
 pkgs/servers/web-apps/hedgedoc/fix-lock.patch | 26 +++++++++++++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/web-apps/hedgedoc/fix-lock.patch

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index e079ac81b30f..1d440ba9d529 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -11,13 +11,13 @@
 }:
 
 let
-  version = "1.9.9";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "hedgedoc";
     repo = "hedgedoc";
     rev = version;
-    hash = "sha256-6eKTgEZ+YLoSmPQWBS95fJ+ioIxeTVlT+moqslByPPw=";
+    hash = "sha256-cRIpcoD9WzLYxKYpkvhRxUmeyJR5z2QyqApzWvQND+s=";
   };
 
   # we cannot use fetchYarnDeps because that doesn't support yarn 2/berry lockfiles
@@ -42,13 +42,15 @@ let
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-Ga+tl4oZlum43tdfez1oWGMHZAfyePGl47S+9NRRvW8=";
+    outputHash = "sha256-RV9xzNVE4//tPVWVaET78ML3ah+hkZ8x6mTAxe5/pdE=";
   };
 
 in stdenv.mkDerivation {
   pname = "hedgedoc";
   inherit version src;
 
+  patches = [ ./fix-lock.patch ];
+
   nativeBuildInputs = [
     makeBinaryWrapper
     yarn
diff --git a/pkgs/servers/web-apps/hedgedoc/fix-lock.patch b/pkgs/servers/web-apps/hedgedoc/fix-lock.patch
new file mode 100644
index 000000000000..439372784ebc
--- /dev/null
+++ b/pkgs/servers/web-apps/hedgedoc/fix-lock.patch
@@ -0,0 +1,26 @@
+diff --git a/yarn.lock b/yarn.lock
+index ace3967..d32e3a2 100644
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -1264,7 +1264,7 @@ __metadata:
+     eslint: "npm:8.57.0"
+     eslint-config-standard: "npm:17.1.0"
+     eslint-plugin-import: "npm:2.29.1"
+-    eslint-plugin-n: "npm:14.0.0"
++    eslint-plugin-n: "npm:15.0.0"
+     eslint-plugin-promise: "npm:6.6.0"
+     eslint-plugin-standard: "npm:4.1.0"
+     exports-loader: "npm:1.1.1"
+@@ -6076,9 +6076,9 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
+-"eslint-plugin-n@npm:14.0.0":
+-  version: 14.0.0
+-  resolution: "eslint-plugin-n@npm:14.0.0"
++"eslint-plugin-n@npm:15.0.0":
++  version: 15.0.0
++  resolution: "eslint-plugin-n@npm:15.0.0"
+   dependencies:
+     eslint-plugin-es: "npm:^4.1.0"
+     eslint-utils: "npm:^3.0.0"
