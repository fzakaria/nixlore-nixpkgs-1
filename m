From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3{11,12}.flask-admin: drop optional boto dependency
Date: Sun, 22 Sep 2024 13:59:20 +0000
Message-ID: <343727.patch.a044feae132d@nixpkgs.nixlore.dev>
In-Reply-To: <343727@nixpkgs.nixlore.dev>
References: <343727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343727/commits/a044feae132d42242438ef4ed3254770bfce0c60
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pending migration to boto3:
<https://github.com/pallets-eco/flask-admin/issues/2347>.
---
 pkgs/development/python-modules/flask-admin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index 38ab5efc7470..e9da4f44b665 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   azure-storage-blob,
-  boto,
   buildPythonPackage,
   fetchpatch,
   fetchFromGitHub,
@@ -53,7 +52,6 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    aws = [ boto ];
     azure = [ azure-storage-blob ];
   };
 
