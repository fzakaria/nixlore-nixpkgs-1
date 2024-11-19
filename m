From: "Charlie Batten" <charlie.batten@microlise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] prusa-slicer: Update version to 2.8.1
Date: Tue, 19 Nov 2024 16:49:42 +0000
Message-ID: <357331.patch.dbc2742b7fbc@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/dbc2742b7fbcb79ec234c51c8ac92c406bcf1510
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index e26949058787..11b67f741bb3 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -40,7 +40,15 @@
 , webkitgtk_4_1
 }:
 let
-  opencascade-occt = opencascade-occt_7_6;
+  opencascade-occt = opencascade-occt_7_6.overrideAttrs (old: {
+    version = "7.6.1";
+    src = fetchFromGitHub {
+      owner = "Open-Cascade-SAS";
+      repo = "OCCT";
+      rev = "V7_6_1";
+      sha256 = "sha256-C02P3D363UwF0NM6R4D4c6yE5ZZxCcu5CpUaoTOxh7E=";
+    };
+  });
   wxGTK-prusa = wxGTK32.overrideAttrs (old: rec {
     pname = "wxwidgets-prusa3d-patched";
     version = "3.2.0";
