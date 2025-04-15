From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bbox: fix build
Date: Tue, 15 Apr 2025 12:00:28 +0000
Message-ID: <398845.patch.b9357a9d1c3f@nixpkgs.nixlore.dev>
In-Reply-To: <398845@nixpkgs.nixlore.dev>
References: <398845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398845/commits/b9357a9d1c3ffc8077ff9e21dae876cd5f5792de
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/bbox/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 0a41bccf7111..7c7dd2527375 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry-core ];
 
+  postPatch = ''
+    substituteInPlace bbox/metrics.py \
+      --replace-warn round_ round
+  '';
+
   propagatedBuildInputs = [
     pyquaternion
     numpy
@@ -46,6 +51,8 @@ buildPythonPackage rec {
     "test_multi_jaccard_index_2d_performance"
   ];
 
+  pythonRelaxDeps = [ "numpy" ];
+
   pythonImportsCheck = [ "bbox" ];
 
   meta = with lib; {
