From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolphin: refactor
Date: Sun, 22 Sep 2024 09:52:45 +0000
Message-ID: <343689.patch.55a3fb75d1b2@nixpkgs.nixlore.dev>
In-Reply-To: <343689@nixpkgs.nixlore.dev>
References: <343689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343689/commits/55a3fb75d1b210450dcfc80ffbdba7fd5960a996
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add thumbnail pkgs to propagatedBuildInputs
so thumbnailing on standalone (no plasma DE) dolphin works
---
 pkgs/applications/kde/dolphin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/kde/dolphin.nix b/pkgs/applications/kde/dolphin.nix
index 69ce5b03e455..a2659dd73a58 100644
--- a/pkgs/applications/kde/dolphin.nix
+++ b/pkgs/applications/kde/dolphin.nix
@@ -29,6 +29,9 @@
   qtwayland,
   qtx11extras,
   qtimageformats,
+  kio-extras,
+  kdegraphics-thumbnailers,
+  ffmpegthumbs,
 }:
 
 mkDerivation {
@@ -74,6 +77,9 @@ mkDerivation {
     qtwayland
     qtx11extras
     qtimageformats
+    kio-extras
+    kdegraphics-thumbnailers
+    ffmpegthumbs
   ];
   outputs = [
     "out"
