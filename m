From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.arcam-fmj: use finalAttrs
Date: Sat, 12 Dec 2026 18:29:10 +0000
Message-ID: <601455.patch.0adf207569cd@nixpkgs.nixlore.dev>
In-Reply-To: <601455@nixpkgs.nixlore.dev>
References: <601455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601455/commits/0adf207569cd4a024fe1e8a655f8e85ba6133f2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arcam-fmj/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index 70853e8c3061..47f342115e2d 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -15,7 +15,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "arcam-fmj";
   version = "3.2.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-joEgIGIT9IFbSJCLyJkdS3tMrxETvQDie3/w0ILZdAA=";
   };
 
@@ -57,8 +57,8 @@ buildPythonPackage rec {
     description = "Python library for speaking to Arcam receivers";
     mainProgram = "arcam-fmj";
     homepage = "https://github.com/elupus/arcam_fmj";
-    changelog = "https://github.com/elupus/arcam_fmj/releases/tag/${src.tag}";
+    changelog = "https://github.com/elupus/arcam_fmj/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
