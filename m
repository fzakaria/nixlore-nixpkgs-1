From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-unwrapped: permit system-level config
Date: Wed, 09 Apr 2025 16:49:57 +0000
Message-ID: <397410.patch.9a1faf89389b@nixpkgs.nixlore.dev>
In-Reply-To: <397410@nixpkgs.nixlore.dev>
References: <397410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397410/commits/9a1faf89389bb1fe9bbd662255da7678695403a2
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4edc2c35c49e..9474e2afb1bc 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -136,7 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
     export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
   '';
 
+  dontAddPrefix = true;
   mesonFlags = [
+    (lib.mesonOption "prefix" "/")
+    (lib.mesonOption "sysconfdir" "etc")
     (lib.mesonOption "default_library" "shared")
     (lib.mesonBool "libmpv" true)
     (lib.mesonEnable "manpage-build" true)
@@ -240,6 +243,14 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  mesonInstallFlags = [
+    "--destdir=${placeholder "out"}"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
   postInstall =
     ''
       # Use a standard font
@@ -257,6 +268,13 @@ stdenv.mkDerivation (finalAttrs: {
         mpv.desktop > umpv.desktop
       printf "NoDisplay=true\n" >> umpv.desktop
       popd
+
+      # Scuffed solution to the problem that everything is installed relative to destdir, while we need to provide multiple outputs.
+      # Since we must set destdir and prefix to ensure that mpv reads from /etc,
+      # the alternative would be to specific libdir, mandir, etc. and use moveToOutput later, which is less reliable, or
+      # patch the source, which would be even less reliable.
+      cp -r $out/nix/* -t /nix
+      rm -rf $out/nix
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications
