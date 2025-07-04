From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.rarfile: fix broken --replace logic
Date: Fri, 04 Jul 2025 14:14:42 +0000
Message-ID: <422428.patch.55ff63d668f5@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/55ff63d668f57317da9ec0bed3feba98fc78ab11
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rarfile/default.nix            | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/rarfile/default.nix b/pkgs/development/python-modules/rarfile/default.nix
index 0c6cf5586eb6..feffcaaaf8bc 100644
--- a/pkgs/development/python-modules/rarfile/default.nix
+++ b/pkgs/development/python-modules/rarfile/default.nix
@@ -28,20 +28,17 @@ buildPythonPackage rec {
     hash = "sha256-ZiwD2LG25fMd4Z+QWsh/x3ceG5QRBH4s/TZDwMnfpNI=";
   };
 
-  prePatch = ''
-    substituteInPlace rarfile.py \
-  ''
-  + (
+  prePatch =
     if useUnrar then
       ''
-        --replace 'UNRAR_TOOL = "unrar"' "UNRAR_TOOL = \"${unrar}/bin/unrar\""
+        substituteInPlace rarfile.py \
+          --replace-fail 'UNRAR_TOOL = "unrar"' 'UNRAR_TOOL = "${unrar}/bin/unrar"'
       ''
     else
       ''
-        --replace 'ALT_TOOL = "bsdtar"' "ALT_TOOL = \"${libarchive}/bin/bsdtar\""
-      ''
-  )
-  + "";
+        substituteInPlace rarfile.py \
+          --replace-fail 'BSDTAR_TOOL = "bsdtar"' 'BSDTAR_TOOL = "${libarchive}/bin/bsdtar"'
+      '';
 
   build-system = [ setuptools ];
 
