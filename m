From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixosTests.lomiri-music-app: Fix OCR
Date: Tue, 13 May 2025 14:01:17 +0000
Message-ID: <406759.patch.7de0cd47d739@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759/commits/7de0cd47d739925c77c5f038d7d0bd3c63bd3c37
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-music-app.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-music-app.nix b/nixos/tests/lomiri-music-app.nix
index 93a3889c9127..354103f90e88 100644
--- a/nixos/tests/lomiri-music-app.nix
+++ b/nixos/tests/lomiri-music-app.nix
@@ -140,8 +140,10 @@ in
 
     with subtest("lomiri music launches"):
         machine.succeed("lomiri-music-app >&2 &")
-        machine.wait_for_text("favorite music")
+        machine.sleep(10)
         machine.send_key("alt-f10")
+        machine.sleep(2)
+        machine.wait_for_text("favorite music")
         machine.screenshot("lomiri-music")
 
     with subtest("lomiri music plays music"):
@@ -187,6 +189,9 @@ in
 
     with subtest("lomiri music localisation works"):
         machine.succeed("env LANG=de_DE.UTF-8 lomiri-music-app .mp4 >&2 &")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(2)
         machine.wait_for_text("Titel")
         machine.screenshot("lomiri-music_localised")
   '';
