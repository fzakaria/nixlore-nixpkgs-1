From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.bbox: pyproject = true; fix build
Date: Fri, 17 Nov 2023 06:56:02 +0000
Message-ID: <268047.patch.9596dd249662@nixpkgs.nixlore.dev>
In-Reply-To: <268047@nixpkgs.nixlore.dev>
References: <268047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268047/commits/9596dd249662428b7109a558b09c93916d6c84a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bbox/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 4f1d0cef7fd0..956647eb98f4 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -4,11 +4,13 @@
 , pythonOlder
 , pyquaternion
 , numpy
+, poetry-core
 }:
 
 buildPythonPackage rec {
   pname = "bbox";
   version = "0.9.4";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -18,6 +20,10 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ pyquaternion numpy ];
+  buildInputs = [ poetry-core ];
+
+  # upstream has no tests
+  doCheck = false;
 
   pythonImportsCheck = [ "bbox" ];
 
