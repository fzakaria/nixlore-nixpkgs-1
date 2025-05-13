From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixosTests.lomiri-gallery-app: Fix OCR
Date: Tue, 13 May 2025 14:01:15 +0000
Message-ID: <406759.patch.391862e72c98@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759/commits/391862e72c985525409c16a6515348705363a6ed
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-gallery-app.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index d8cf7466656a..c7cec10d875c 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -59,8 +59,15 @@
       machine.succeed("mkdir /root/Pictures /root/Videos")
       # Setup example data, OCR-friendly:
       # - White square, black text
+      # - Small text for display OCR
+      # - Big text for gallery preview OCR
       # - uppercase extension
-      machine.succeed("magick -size 500x500 -background white -fill black canvas:white -pointsize 70 -annotate +100+300 '${imageLabel}' /root/Pictures/output.PNG")
+      machine.succeed(
+          "magick -size 500x500 -background white -fill black canvas:white "
+          + "-pointsize 20 -annotate +100+100 '${imageLabel}' "
+          + "-pointsize 50 -annotate +100+300 '${imageLabel}' "
+          + "/root/Pictures/output.PNG"
+      )
 
       # Different image formats
       machine.succeed("magick /root/Pictures/output.PNG /root/Pictures/output.JPG")
