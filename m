From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] soundwireserver: use stdenvNoCC.mkDerivation and wrapQtAppsHook
Date: Mon, 14 Oct 2024 17:14:22 +0000
Message-ID: <348577.patch.043347c00cf6@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/043347c00cf62f9362cac1550b8b2ae7ccdff613
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 pkgs/by-name/so/soundwireserver/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soundwireserver/package.nix b/pkgs/by-name/so/soundwireserver/package.nix
index 1d04e48129d5..06a93d90af00 100644
--- a/pkgs/by-name/so/soundwireserver/package.nix
+++ b/pkgs/by-name/so/soundwireserver/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
+  stdenvNoCC,
   qt5,
   autoPatchelfHook,
   fetchzip,
   portaudio,
 }:
 
-qt5.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "soundwire";
   version = "3.0";
 
@@ -17,6 +18,7 @@ qt5.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
