From: "Charlie B" <charlie@charliebatten.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] prusa-slicer: Set opencascade version
Date: Fri, 22 Nov 2024 17:59:21 +0000
Message-ID: <358215.patch.36efb72e4239@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215/commits/36efb72e4239278f5455ae63cf490226c5e2bae3
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index a897f1a7e23a..618e83bd9ee9 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -39,7 +39,15 @@
 , wxGTK-override ? null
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
