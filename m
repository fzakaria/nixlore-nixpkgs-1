From: "Charlie Batten" <charlie.batten@microlise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] prusa-slicer: add webkitgtk dep
Date: Tue, 19 Nov 2024 16:49:40 +0000
Message-ID: <357331.patch.a488be7bd79d@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/a488be7bd79d9208f90ef8642d0ff527d02b11de
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 8d68045e94dd..982fce17260d 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -37,6 +37,7 @@
 , catch2
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 , wxGTK-override ? null
+, webkitgtk_4_1
 }:
 let
   opencascade-occt = opencascade-occt_7_6;
@@ -126,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbgcode
     heatshrink
     catch2
+    webkitgtk_4_1
   ] ++ lib.optionals withSystemd [
     systemd
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
