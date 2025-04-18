From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.tumbler: backport PDF thumbnail generation fix
Date: Fri, 18 Apr 2025 14:04:18 +0000
Message-ID: <399755.patch.678f4fc48bbb@nixpkgs.nixlore.dev>
In-Reply-To: <399755@nixpkgs.nixlore.dev>
References: <399755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399755/commits/678f4fc48bbbe3c6da2f8122e4baa101bbd7a22b
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/tumbler/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 764a093516d5..6c4305e59535 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkXfceDerivation,
+  fetchpatch,
   ffmpegthumbnailer,
   gdk-pixbuf,
   glib,
@@ -58,6 +59,14 @@ mkXfceDerivation {
     wrapGApp $out/lib/tumbler-1/tumblerd
   '';
 
+  patches = [
+    (fetchpatch {
+      name = "only-use-embedded-pdf-thumbnail-if-resolution-suffices.patch";
+      url = "https://gitlab.xfce.org/xfce/tumbler/-/merge_requests/35.patch";
+      hash = "sha256-aFJoWWzTaikqCw6C1LH+BFxst/uKkOGT1QK9Mx8/8/c=";
+    })
+  ];
+
   meta = with lib; {
     description = "D-Bus thumbnailer service";
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
