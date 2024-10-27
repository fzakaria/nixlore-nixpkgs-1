From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-madvr2: 1.6.32 -> 1.6.33
Date: Sun, 27 Oct 2024 04:22:44 +0000
Message-ID: <351560.patch.f7300dc4da0a@nixpkgs.nixlore.dev>
In-Reply-To: <351560@nixpkgs.nixlore.dev>
References: <351560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351560/commits/f7300dc4da0a137d94f7bde47371ed8ca4f00825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iloveicedgreentea/py-madvr/compare/refs/tags/1.6.32...v1.6.33

Changelog: https://github.com/iloveicedgreentea/py-madvr/releases/tag/v1.6.33
---
 pkgs/development/python-modules/py-madvr2/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/py-madvr2/default.nix b/pkgs/development/python-modules/py-madvr2/default.nix
index 05799d43226a..32eb2a7c6667 100644
--- a/pkgs/development/python-modules/py-madvr2/default.nix
+++ b/pkgs/development/python-modules/py-madvr2/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "py-madvr2";
-  version = "1.6.32";
+  version = "1.6.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iloveicedgreentea";
     repo = "py-madvr";
-    rev = "refs/tags/${version}";
-    hash = "sha256-yD8DNhYG9oauEGKnX8Qnh0oSwG/AZa8FIRtHVq4DyTE=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-z+PVLz9eApGJ94I/Jp0MyqNpKQwIemk8j+OyqFmIbgI=";
   };
 
   build-system = [ setuptools ];
@@ -28,11 +28,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # https://github.com/iloveicedgreentea/py-madvr/issues/12
-  doCheck = false;
-
   meta = {
-    changelog = "https://github.com/iloveicedgreentea/py-madvr/releases/tag/${version}";
+    changelog = "https://github.com/iloveicedgreentea/py-madvr/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     description = "Control MadVR Envy over IP";
     homepage = "https://github.com/iloveicedgreentea/py-madvr";
     license = lib.licenses.mit;
