From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mido: relax packaging dependency
Date: Tue, 09 Apr 2024 14:20:44 +0000
Message-ID: <302843.patch.7310bda4f65e@nixpkgs.nixlore.dev>
In-Reply-To: <302843@nixpkgs.nixlore.dev>
References: <302843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302843/commits/7310bda4f65e4472f60de3d255aaa91ffefe331f
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mido/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mido/default.nix b/pkgs/development/python-modules/mido/default.nix
index 90b5128e4747..fc2a97689806 100644
--- a/pkgs/development/python-modules/mido/default.nix
+++ b/pkgs/development/python-modules/mido/default.nix
@@ -6,6 +6,7 @@
 , portmidi
 , python-rtmidi
 , pytestCheckHook
+, pythonRelaxDepsHook
 , pythonOlder
 , setuptools
 , setuptools-scm
@@ -33,6 +34,11 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     setuptools-scm
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "packaging"
   ];
 
   propagatedBuildInputs = [
