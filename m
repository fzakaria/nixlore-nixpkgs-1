From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] pshs: 0.3.4 -> 0.4.3
Date: Thu, 11 Jul 2024 23:21:00 +0000
Message-ID: <326402.patch.f67cebe1cf6c@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/f67cebe1cf6cba5beb5b4d3a0bc7b81c321519c7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes a fix for miniupnpc 2.2.8.
---
 pkgs/by-name/ps/pshs/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index 72414aca0a7d..a51d8bf90774 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -2,28 +2,31 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  meson,
+  ninja,
   pkg-config,
   libevent,
   file,
   qrencode,
+  openssl,
   miniupnpc,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pshs";
-  version = "0.3.4";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
-    owner = "mgorny";
+    owner = "projg2";
     repo = "pshs";
     rev = "v${finalAttrs.version}";
-    sha256 = "1j8j4r0vsmp6226q6jdgf9bzhx3qk7vdliwaw7f8kcsrkndkg6p4";
+    hash = "sha256-sfhhxeQa0rmBerfAemuHou0N001Zq5Hh7s7utxLQHOI=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
+    ninja
     pkg-config
   ];
 
@@ -31,14 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     file
     qrencode
+    openssl
     miniupnpc
   ];
 
   strictDeps = true;
 
-  # SSL requires libevent at 2.1 with ssl support
-  configureFlags = [ "--disable-ssl" ];
-
   __structuredAttrs = true;
 
   passthru.updateScript = nix-update-script { };
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pshs";
     homepage = "https://github.com/mgorny/pshs";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    license = lib.licenses.bsd3;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
 })
