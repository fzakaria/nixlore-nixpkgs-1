From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] miniupnpc: modernize, add versionCheckHook
Date: Thu, 06 Mar 2025 09:41:52 +0000
Message-ID: <387547.patch.b890f62df9c6@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547/commits/b890f62df9c62a3cabe442188ef7ca19ca03792f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpc/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index 2b240ff1c5e5..2078657acda4 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  versionCheckHook,
   nixosTests,
 }:
 
@@ -13,7 +14,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "miniupnp";
     repo = "miniupnp";
-    rev = "miniupnpc_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "miniupnpc_${lib.replaceStrings [ "." ] [ "_" ] version}";
     hash = "sha256-Fjd4JPk6Uc7cPPQu9NiBv82XArd11TW+7sTL3wC9/+s=";
   };
 
@@ -26,6 +27,12 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "UPNPC_BUILD_STATIC" stdenv.hostPlatform.isStatic)
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/upnpc";
+  doInstallCheck = true;
+
   doCheck = !stdenv.hostPlatform.isFreeBSD;
 
   postInstall = ''
@@ -40,11 +47,11 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) upnp;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://miniupnp.tuxfamily.org/";
     description = "Client that implements the UPnP Internet Gateway Device (IGD) specification";
-    platforms = with platforms; linux ++ freebsd ++ darwin;
-    license = licenses.bsd3;
+    platforms = with lib.platforms; linux ++ freebsd ++ darwin;
+    license = lib.licenses.bsd3;
     mainProgram = "upnpc";
   };
 }
