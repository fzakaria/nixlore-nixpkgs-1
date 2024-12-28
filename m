From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.migen: unstable-2024-07-21 -> 0.9.2-unstable-2024-12-25
Date: Sat, 28 Dec 2024 17:43:53 +0000
Message-ID: <368875.patch.b6956c491f78@nixpkgs.nixlore.dev>
In-Reply-To: <368875@nixpkgs.nixlore.dev>
References: <368875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368875/commits/b6956c491f782902f890809012d99cfe0b2f8117
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update gets it working with Python 3.13.
---
 pkgs/development/python-modules/migen/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 910b46a51212..830348a68d2a 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -5,18 +5,19 @@
   setuptools,
   colorama,
   pytestCheckHook,
+  unstableGitUpdater,
 }:
 
 buildPythonPackage {
   pname = "migen";
-  version = "unstable-2024-07-21";
+  version = "0.9.2-unstable-2024-12-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-labs";
     repo = "migen";
-    rev = "9279e8623f8433bc4f23ac51e5e2331bfe544417";
-    hash = "sha256-z3LRhNmKZrjr6rFD0yxtccSa/SWvFIYmb+G/D5d2Jd8=";
+    rev = "4c2ae8dfeea37f235b52acb8166f12acaaae4f7c";
+    hash = "sha256-P4vaF+9iVekRAC2/mc9G7IwI6baBpPAxiDQ8uye4sAs=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -27,6 +28,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "migen" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = " A Python toolbox for building complex digital hardware";
     homepage = "https://m-labs.hk/migen";
