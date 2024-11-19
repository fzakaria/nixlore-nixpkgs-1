From: "Charlie Batten" <charlie.batten@microlise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] prusa-slicer: add overlay for eigen
Date: Tue, 19 Nov 2024 16:49:43 +0000
Message-ID: <357331.patch.4bf46e480f21@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/4bf46e480f21355d004f8043d0a3a1bcd4bbb0db
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 11b67f741bb3..8ae6632910de 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -49,6 +49,15 @@ let
       sha256 = "sha256-C02P3D363UwF0NM6R4D4c6yE5ZZxCcu5CpUaoTOxh7E=";
     };
   });
+  eigen = eigen.overrideAttrs (old: {
+    name = "eigen-3.3.7";
+    src = fetchurl {
+      url = "https://bitbucket.org/eigen/eigen/get/3.3.7.tar.gz";
+      name = "eigen-3.3.7.tar.gz";
+      sha256 = "1nnh0v82a5xibcjaph51mx06mxbllk77fvihnd5ba0kpl23yz13y";
+    };
+    patches = [ ./include-dir.patch ];
+  });
   wxGTK-prusa = wxGTK32.overrideAttrs (old: rec {
     pname = "wxwidgets-prusa3d-patched";
     version = "3.2.0";
