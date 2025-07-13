From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] meson: use python3Packages
Date: Sun, 13 Jul 2025 20:45:42 +0000
Message-ID: <424913.patch.f725590ed87a@nixpkgs.nixlore.dev>
In-Reply-To: <424913@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913/commits/f725590ed87aeac239352ad59c0be38b292d3a57
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix  | 7 +++++--
 pkgs/top-level/python-packages.nix | 4 ++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 7674462985cc..f0f5792442d0 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -8,13 +8,16 @@
   llvmPackages,
   ninja,
   pkg-config,
-  python3,
+  python3Packages,
   replaceVars,
   writeShellScriptBin,
   zlib,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  python3 = python3Packages.python;
+in
+python3Packages.buildPythonApplication rec {
   pname = "meson";
   version = "1.8.2";
   format = "setuptools";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6669372f0255..51cc2c1a8ccf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9043,7 +9043,7 @@ self: super: with self; {
   meshtastic = callPackage ../development/python-modules/meshtastic { };
 
   meson = toPythonModule (
-    (pkgs.meson.override { python3 = python; }).overridePythonAttrs (oldAttrs: {
+    (pkgs.meson.override { python3Packages = self; }).overridePythonAttrs (oldAttrs: {
       # We do not want the setup hook in Python packages because the build is performed differently.
       setupHook = null;
     })
@@ -14817,7 +14817,7 @@ self: super: with self; {
 
   pythonix = callPackage ../development/python-modules/pythonix {
     nix = pkgs.nixVersions.nix_2_3;
-    meson = pkgs.meson.override { python3 = self.python; };
+    meson = pkgs.meson.override { python3Packages = self; };
   };
 
   pythonnet = callPackage ../development/python-modules/pythonnet { };
