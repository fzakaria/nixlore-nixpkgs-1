From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: sync with botocore
Date: Wed, 08 May 2024 11:12:29 +0000
Message-ID: <310068.r2045362226@nixpkgs.nixlore.dev>
In-Reply-To: <310068@nixpkgs.nixlore.dev>
References: <310068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310068#pullrequestreview-2045362226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyproject.toml already specifies the botocore version, perhaps just adding an assert and a comment in pythonRelaxDeps would suffice? (and thanks for fixing!)

assert.diff
```diff
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index f229c8999360..e19577203320 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -8,7 +8,8 @@
 , awscli
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+clipkg = python3.pkgs.buildPythonApplication rec {
   pname = "awscli";
   version = "1.32.58"; # N.B: if you change this, change botocore and boto3 to a matching version too
   pyproject = true;
@@ -23,7 +24,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
-    "botocore"
+    # botocore must not be relaxed
     "colorama"
     "docutils"
     "rsa"
@@ -86,4 +87,7 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "aws";
     maintainers = with maintainers; [ anthonyroussel ];
   };
-}
+};
+in
+assert clipkg ? pythonRelaxDeps -> !(lib.elem "botocore" clipkg.pythonRelaxDeps);
+clipkg
```
