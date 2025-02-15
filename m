From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bililiverecorder: format
Date: Sat, 15 Feb 2025 18:11:50 +0000
Message-ID: <382381.patch.564acb6f6cdc@nixpkgs.nixlore.dev>
In-Reply-To: <382381@nixpkgs.nixlore.dev>
References: <382381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382381/commits/564acb6f6cdc50a6ba4f98bea6ca1c4d45096615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bililiverecorder/package.nix | 29 +++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bi/bililiverecorder/package.nix b/pkgs/by-name/bi/bililiverecorder/package.nix
index af7b1b432a36..244d54640f35 100644
--- a/pkgs/by-name/bi/bililiverecorder/package.nix
+++ b/pkgs/by-name/bi/bililiverecorder/package.nix
@@ -1,17 +1,20 @@
-{ lib
-, stdenv
-, fetchzip
-, makeWrapper
-, dotnetCorePackages
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  dotnetCorePackages,
 }:
 
 let
   pname = "bililiverecorder";
 
-  dotnet = with dotnetCorePackages; combinePackages [
-    runtime_6_0-bin
-    aspnetcore_6_0-bin
-  ];
+  dotnet =
+    with dotnetCorePackages;
+    combinePackages [
+      runtime_6_0-bin
+      aspnetcore_6_0-bin
+    ];
 
   version = "2.13.0";
   hash = "sha256-4OQ2gut/eLk4CXRN5E3Z8XobXsT3bSmtmJEcHzHcz/0=";
@@ -40,13 +43,13 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Convenient free open source bilibili live recording tool";
     homepage = "https://rec.danmuji.org/";
     changelog = "https://github.com/BililiveRecorder/BililiveRecorder/releases/tag/${version}";
     mainProgram = "BililiveRecorder";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ zaldnoay ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zaldnoay ];
+    platforms = lib.platforms.unix;
   };
 }
