From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python313Packages.highdicom: skip bulk update
Date: Mon, 27 Jan 2025 09:03:14 +0000
Message-ID: <377253.patch.1691648bc602@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/1691648bc602d7848d7c3ac0a3887fd0955a4e7a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/highdicom/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index fd3a9318b8ca..55cd74fc0593 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -91,6 +91,9 @@ buildPythonPackage rec {
     "highdicom.sc"
   ];
 
+  # updates the wrong fetcher
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "High-level DICOM abstractions for Python";
     homepage = "https://highdicom.readthedocs.io";
