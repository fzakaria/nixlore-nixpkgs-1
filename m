From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ncspot: add a simple test
Date: Tue, 14 Nov 2023 18:27:50 +0000
Message-ID: <267502.patch.66a5316eeede@nixpkgs.nixlore.dev>
In-Reply-To: <267502@nixpkgs.nixlore.dev>
References: <267502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267502/commits/66a5316eeede064cd526d994683fc37fc8b7f023
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncspot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/ncspot/default.nix b/pkgs/applications/audio/ncspot/default.nix
index 9f22f804859c..84fc9169a8f2 100644
--- a/pkgs/applications/audio/ncspot/default.nix
+++ b/pkgs/applications/audio/ncspot/default.nix
@@ -13,6 +13,8 @@
 , withPortAudio ? false, portaudio
 , withMPRIS ? true, withNotify ? true, dbus
 , nix-update-script
+, testers
+, ncspot
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -56,6 +58,7 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = ncspot; };
   };
 
   meta = with lib; {
