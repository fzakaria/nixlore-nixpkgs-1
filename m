From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.cirq-pasqal: replace broken dependency substitution with relaxed dep
Date: Fri, 16 May 2025 19:52:49 +0000
Message-ID: <407718.patch.213d00a8fa88@nixpkgs.nixlore.dev>
In-Reply-To: <407718@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718/commits/213d00a8fa88f6a7bb07e6da71e741de6d1850f7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-pasqal/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-pasqal/default.nix b/pkgs/development/python-modules/cirq-pasqal/default.nix
index 62d946ea4617..db0e5d2455b5 100644
--- a/pkgs/development/python-modules/cirq-pasqal/default.nix
+++ b/pkgs/development/python-modules/cirq-pasqal/default.nix
@@ -13,13 +13,12 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/${pname}";
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace-fail "requests~=2.18" "requests"
-  '';
-
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "requests"
+  ];
+
   dependencies = [
     cirq-core
     requests
