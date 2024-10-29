From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] stdenv/darwin: remove code for old SDKs
Date: Tue, 29 Oct 2024 15:25:44 +0000
Message-ID: <352129.patch.c00c40ba8b99@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/c00c40ba8b994305961b1263255252b5194b588b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 2dfb34e40372..ab8eae632978 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -28,14 +28,7 @@ assert crossSystem == localSystem;
 let
   inherit (localSystem) system;
 
-  sdkMajorVersion =
-    let
-      inherit (localSystem) darwinSdkVersion;
-    in
-    if lib.versionOlder darwinSdkVersion "11" then
-      lib.versions.majorMinor darwinSdkVersion
-    else
-      lib.versions.major darwinSdkVersion;
+  sdkMajorVersion = lib.versions.major localSystem.darwinSdkVersion;
 
   commonImpureHostDeps = [
     "/bin/sh"
