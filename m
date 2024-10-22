From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotspot: 1.5.0 -> 1.5.1
Date: Tue, 22 Oct 2024 18:11:20 +0000
Message-ID: <350525.patch.06ed20ba2d30@nixpkgs.nixlore.dev>
In-Reply-To: <350525@nixpkgs.nixlore.dev>
References: <350525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350525/commits/06ed20ba2d302918ebd8d3a150182043de04cba7
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/analysis/hotspot/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index f769ac1b28c6..7aa3f922e291 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -7,7 +7,6 @@
 , wrapQtAppsHook
 , elfutils
 , fetchFromGitHub
-, fetchpatch
 , kconfigwidgets
 , kddockwidgets
 , ki18n
@@ -28,25 +27,16 @@
 
 stdenv.mkDerivation rec {
   pname = "hotspot";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = "hotspot";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FJkDPWqNwoWg/15tvMnwke7PVtWVuqT0gtJBFQE0qZ4=";
+    hash = "sha256-O2wp19scyHIwIY2AzKmPmorGXDH249/OhSg+KtzOYhI=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Backport stuck UI bug fix
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://github.com/KDAB/hotspot/commit/7639dee8617dba9b88182c7ff4887e8d3714ac98.patch";
-      hash = "sha256-aAo9uEy+MBztMhnC5jB08moZBeRCENU22R39pqSBXOY=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
