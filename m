From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compiledb: 0.10.1 -> 0.10.7
Date: Mon, 24 Mar 2025 03:31:36 +0000
Message-ID: <392607.patch.8595ce3ed671@nixpkgs.nixlore.dev>
In-Reply-To: <392607@nixpkgs.nixlore.dev>
References: <392607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392607/commits/8595ce3ed671887b6ef9e883afe8e1299a4d834c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compiledb/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
index 47fa3a007ecd..e2758b001ecb 100644
--- a/pkgs/by-name/co/compiledb/package.nix
+++ b/pkgs/by-name/co/compiledb/package.nix
@@ -7,22 +7,24 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "compiledb";
-  version = "0.10.1";
+  version = "0.10.7";
   pyproject = true;
 
-  build-system = [ python3Packages.setuptools ];
-
   src = fetchFromGitHub {
     owner = "nickdiego";
     repo = "compiledb";
-    tag = "v${version}";
-    hash = "sha256-pN2F0bFT5r8w+8kZOP/tU7Cx1SDN81fzkMfnj19jMWM=";
+    tag = version;
+    hash = "sha256-toqBf5q1EfZVhZN5DAtxkyFF7UlyNbqxWAIWFMwacxw=";
   };
 
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
   dependencies = with python3Packages; [
     click
     bashlex
-    shutilwhich
   ];
 
   # fix the tests
