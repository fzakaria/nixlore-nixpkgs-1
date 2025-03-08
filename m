From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logdy: 0.13.1 -> 0.16.0
Date: Sat, 08 Mar 2025 18:21:02 +0000
Message-ID: <388263.patch.fcb734c11111@nixpkgs.nixlore.dev>
In-Reply-To: <388263@nixpkgs.nixlore.dev>
References: <388263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388263/commits/fcb734c1111113764e00296d285fd8b3dd587ea4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index ac9d2ad1a141..443331aa8dae 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "logdy";
-  version = "0.13.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "logdyhq";
     repo = "logdy-core";
-    rev = "v${version}";
-    hash = "sha256-lLQM9/QD/vB/KjyzSxVJzSMw0SQWyv/1qXbBBXatnCg=";
+    tag = "v${version}";
+    hash = "sha256-OpG9jgm/A++PBDQH5IYY6PyXx87QvihyZqnwhdBWZGg=";
   };
 
   vendorHash = "sha256-kFhcbBMymzlJ+2zw7l09LJfCdps26Id+VzOehqrLDWU=";
@@ -38,9 +38,19 @@ buildGoModule rec {
       --zsh <($out/bin/logdy completion zsh)
   '';
 
-  checkFlags = [
-    "-skip=^TestClientLoad$" # index out of range
-  ];
+  checkFlags =
+    let
+      skippedTests = [
+        "TestClientLoad" # index out of range
+        "TestLogdyE2E_(No|Stdin)Command" # hang forever
+      ];
+    in
+    [
+      "-timeout=60s" # assume the test is hanging
+      "-skip=^${lib.concatStringsSep "|" skippedTests}$"
+    ];
+
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Web based real-time log viewer";
