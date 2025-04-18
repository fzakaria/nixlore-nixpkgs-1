From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! xfce.tumbler: backport PDF thumbnail generation fix
Date: Fri, 18 Apr 2025 14:04:19 +0000
Message-ID: <399755.patch.266c18ee538c@nixpkgs.nixlore.dev>
In-Reply-To: <399755@nixpkgs.nixlore.dev>
References: <399755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399755/commits/266c18ee538c68dfa9e3ab50854581e1e7c43627
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small nitpicks but I don't want to block merge :-)
I will squash merge this.
---
 pkgs/desktops/xfce/core/tumbler/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 6c4305e59535..034a6ade836d 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -26,6 +26,16 @@ mkXfceDerivation {
 
   sha256 = "sha256-GmEMdG8Ikd4Tq/1ntCHiN0S7ehUXqzMX7OtXsycLd6E=";
 
+  patches = [
+    # Fixes PDF previews staying low resolution
+    # https://gitlab.xfce.org/xfce/tumbler/-/merge_requests/35
+    (fetchpatch {
+      name = "only-use-embedded-pdf-thumbnail-if-resolution-suffices.patch";
+      url = "https://gitlab.xfce.org/xfce/tumbler/-/commit/69a704e0f4e622861ce4007f6f3f4f6f6b962689.patch";
+      hash = "sha256-aFJoWWzTaikqCw6C1LH+BFxst/uKkOGT1QK9Mx8/8/c=";
+    })
+  ];
+
   buildInputs = [
     libxfce4util
     ffmpegthumbnailer
@@ -59,14 +69,6 @@ mkXfceDerivation {
     wrapGApp $out/lib/tumbler-1/tumblerd
   '';
 
-  patches = [
-    (fetchpatch {
-      name = "only-use-embedded-pdf-thumbnail-if-resolution-suffices.patch";
-      url = "https://gitlab.xfce.org/xfce/tumbler/-/merge_requests/35.patch";
-      hash = "sha256-aFJoWWzTaikqCw6C1LH+BFxst/uKkOGT1QK9Mx8/8/c=";
-    })
-  ];
-
   meta = with lib; {
     description = "D-Bus thumbnailer service";
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
