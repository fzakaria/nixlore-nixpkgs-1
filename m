From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.withings-sync: 4.2.5 -> 4.2.6
Date: Thu, 28 Nov 2024 08:17:00 +0000
Message-ID: <359780.patch.9a4eeca7a676@nixpkgs.nixlore.dev>
In-Reply-To: <359780@nixpkgs.nixlore.dev>
References: <359780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359780/commits/9a4eeca7a67653009daca66f3676fbe215525fd5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaroslawhartman/withings-sync/compare/refs/tags/v4.2.5...v4.2.6

Changelog: https://github.com/jaroslawhartman/withings-sync/releases/tag/v4.2.6
---
 .../development/python-modules/withings-sync/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 8f1468ab3993..928403789a33 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "withings-sync";
-  version = "4.2.5";
+  version = "4.2.6";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -21,9 +21,14 @@ buildPythonPackage rec {
     owner = "jaroslawhartman";
     repo = "withings-sync";
     rev = "refs/tags/v${version}";
-    hash = "sha256-4gxJwe8v4trTysGBNORX7C54EUzFIPwpVLfKSNxJ8y4=";
+    hash = "sha256-rljzE/sEVBqG2vWcKmoC2fm9I06onMmDkf60rkq9k3g=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'read(".VERSION")' '"${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
