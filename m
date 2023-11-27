From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.img2pdf: 0.5.0 -> 0.5.1
Date: Mon, 27 Nov 2023 06:59:04 +0000
Message-ID: <270361.patch.8a13231bfbb7@nixpkgs.nixlore.dev>
In-Reply-To: <270361@nixpkgs.nixlore.dev>
References: <270361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270361/commits/8a13231bfbb7ac38926e398d6fc3477a8fdf68cf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.mister-muffin.de/josch/img2pdf/src/tag/0.5.1/CHANGES.rst
(cherry picked from commit 3d2902dd2e41dfa518c3e05fdbbb34b8d8be5d9d)
---
 .../python-modules/img2pdf/default-icc-profile.patch  | 11 +++++++----
 pkgs/development/python-modules/img2pdf/default.nix   |  4 ++--
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/img2pdf/default-icc-profile.patch b/pkgs/development/python-modules/img2pdf/default-icc-profile.patch
index 139eafd63ced..28d334a71e6b 100644
--- a/pkgs/development/python-modules/img2pdf/default-icc-profile.patch
+++ b/pkgs/development/python-modules/img2pdf/default-icc-profile.patch
@@ -1,8 +1,8 @@
 diff --git a/src/img2pdf.py b/src/img2pdf.py
-index 036232b..d2e7829 100755
+index f89670b..01ec4d3 100755
 --- a/src/img2pdf.py
 +++ b/src/img2pdf.py
-@@ -3815,14 +3815,7 @@ def gui():
+@@ -3841,17 +3841,7 @@ def validate_icc(fname):
  
  
  def get_default_icc_profile():
@@ -11,8 +11,11 @@ index 036232b..d2e7829 100755
 -        "/usr/share/color/icc/OpenICC/sRGB.icc",
 -        "/usr/share/color/icc/colord/sRGB.icc",
 -    ]:
--        if os.path.exists(profile):
--            return profile
+-        if not os.path.exists(profile):
+-            continue
+-        if not file_is_icc(profile):
+-            continue
+-        return profile
 -    return "/usr/share/color/icc/sRGB.icc"
 +    return "@srgbProfile@"
  
diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index a94681ada0f1..3bfbb03fc675 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "img2pdf";
-  version = "0.5.0";
+  version = "0.5.1";
   disabled = isPy27;
 
   pyproject = true;
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "josch";
     repo = "img2pdf";
     rev = version;
-    hash = "sha256-k0GqBTS8PvYDmjzyLCSdQB7oBakrEQYJcQykDNrzgcA=";
+    hash = "sha256-mrNTc37GrHTc7NW0sYI1FlAOlnvXum02867enqHsAEQ=";
   };
 
   patches = [
