From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4v: Fix dbus error
Date: Tue, 25 Jun 2024 17:37:33 +0000
Message-ID: <322464.patch.d869bf25e3f4@nixpkgs.nixlore.dev>
In-Reply-To: <322464@nixpkgs.nixlore.dev>
References: <322464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322464/commits/d869bf25e3f4aabaa7b427c8d074791a1a00985b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following error on Linux:

    Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
    Aborted (core dumped)
---
 .../applications/version-management/p4v/linux.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 6a9d6ba6aad4..7ab3fd99ee21 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ lib
+, stdenv
 , autoPatchelfHook
 , cups
 , dbus
@@ -16,6 +17,7 @@
 , libinput
 , libxcb
 , libxkbcommon
+, makeWrapper
 , nss
 , qttools
 , qtwebengine
@@ -73,6 +75,12 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  inherit unwrapped;
+
   # Build a "clean" version of the package so that we don't add extra ".bin" or
   # configuration files to users' PATHs. We can't easily put the unwrapped
   # package files in libexec (where they belong, probably) because the upstream
@@ -80,7 +88,10 @@ stdenv.mkDerivation {
   buildCommand = ''
     mkdir -p $out/bin
     for f in p4admin p4merge p4v p4vc; do
-      ln -s ${unwrapped}/bin/$f $out/bin
+      # Qt has trouble finding libdbus-1 dynamically, so we provide a wrapper.
+      # When resolved, this could be reduced to a symlink again.
+      makeWrapper $unwrapped/bin/$f $out/bin/$f \
+        --prefix LD_LIBRARY_PATH : "${lib.getLib dbus}/lib"
     done
   '';
   preferLocalBuild = true;
