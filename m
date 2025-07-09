From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nibabel: fix test
Date: Wed, 09 Jul 2025 08:45:09 +0000
Message-ID: <423726.patch.171197b40dad@nixpkgs.nixlore.dev>
In-Reply-To: <423726@nixpkgs.nixlore.dev>
References: <423726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423726/commits/171197b40dad5dedd2cb84e5eacd5d01ecf95270
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index b905f1c4a75d..5d81a0b8daf3 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch2,
   pythonOlder,
   hatchling,
   hatch-vcs,
@@ -32,6 +33,13 @@ buildPythonPackage rec {
     hash = "sha256-C9ymUDsceEtEbHRaRUI2fed1bPug1yFDuR+f+3i+Vps=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/nipy/nibabel/commit/3f40a3bc0c4bd996734576a15785ad0f769a963a.patch?full_index=1";
+      hash = "sha256-URsxgP6Sd5IIOX20GtAYtWBWOhw+Hiuhgu1oa8o8NXk=";
+    })
+  ];
+
   build-system = [
     hatchling
     hatch-vcs
