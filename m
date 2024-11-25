From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudflare-warp: add versionCheckHook
Date: Mon, 25 Nov 2024 11:15:00 +0000
Message-ID: <358956.patch.191f38e09634@nixpkgs.nixlore.dev>
In-Reply-To: <358956@nixpkgs.nixlore.dev>
References: <358956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358956/commits/191f38e09634ccf0159a3d57eb958385fe401e67
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preferred hook rather than passthru.tests.version here.
Especially this package is unfree and ofboard skips.

- https://github.com/NixOS/nixpkgs/pull/358956#discussion_r1871002548
- f42d4debf076b03f48b24fb59a7a75d0d8c29363
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index cc629fb850a0..a20d7bf95ddc 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   autoPatchelfHook,
+  versionCheckHook,
   copyDesktopItems,
   dbus,
   dpkg,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
+    versionCheckHook
     makeWrapper
     copyDesktopItems
   ];
@@ -99,6 +101,10 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/warp-svc --prefix PATH : ${lib.makeBinPath [ nftables ]}
   '';
 
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
   meta = with lib; {
     description = "Replaces the connection between your device and the Internet with a modern, optimized, protocol";
     homepage = "https://pkg.cloudflareclient.com/packages/cloudflare-warp";
