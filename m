From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weblate: 5.10.4 -> 5.11
Date: Tue, 15 Apr 2025 21:27:11 +0000
Message-ID: <398994.patch.ded0f802e1bd@nixpkgs.nixlore.dev>
In-Reply-To: <398994@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994/commits/ded0f802e1bd4eaa445e54822fb9275329eb3225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/WeblateOrg/weblate/compare/refs/tags/weblate-5.10.4...weblate-5.11

Changelog:
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.11
---
 pkgs/by-name/we/weblate/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index b669fdfb9f93..d0ba6ade99bb 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -27,7 +27,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.10.4";
+  version = "5.11";
 
   pyproject = true;
 
@@ -40,7 +40,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-ReODTMaKMkvbaR8JETSeOrXxQIsL1Vy1pjKYWo5mw+A=";
+    hash = "sha256-A1XnXr97DhAZpDlttsMTBjOgdSO/bEN5jfOgZrzcxQo=";
   };
 
   patches = [
@@ -89,6 +89,7 @@ python.pkgs.buildPythonApplication rec {
       cyrtranslit
       dateparser
       diff-match-patch
+      disposable-email-domains
       django-appconf
       django-celery-beat
       django-compressor
@@ -176,14 +177,15 @@ python.pkgs.buildPythonApplication rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Web based translation tool with tight version control integration";
     homepage = "https://weblate.org/";
-    license = with licenses; [
+    changelog = "https://github.com/WeblateOrg/weblate/releases/tag/weblate-${version}";
+    license = with lib.licenses; [
       gpl3Plus
       mit
     ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ erictapen ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ erictapen ];
   };
 }
