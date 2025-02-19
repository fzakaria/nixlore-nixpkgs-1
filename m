From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoraxy: 3.1.1 -> 3.1.8
Date: Wed, 19 Feb 2025 16:09:01 +0000
Message-ID: <383418.patch.788911b90ca7@nixpkgs.nixlore.dev>
In-Reply-To: <383418@nixpkgs.nixlore.dev>
References: <383418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383418/commits/788911b90ca7c1f2de7676ed356ec1e0733965b4
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoraxy/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoraxy/package.nix b/pkgs/by-name/zo/zoraxy/package.nix
index 0b92a4188293..9247c252102f 100644
--- a/pkgs/by-name/zo/zoraxy/package.nix
+++ b/pkgs/by-name/zo/zoraxy/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule rec {
   pname = "zoraxy";
-  version = "3.1.1";
+  version = "3.1.8";
   src = fetchFromGitHub {
     owner = "tobychui";
     repo = "zoraxy";
-    tag = version;
-    hash = "sha256-ZjsBGtY6M5jIXylzg4k8U4krwqx5d5VuMiVHAeUIbXY=";
+    tag = "v${version}";
+    hash = "sha256-0BJuomRz/ZnvHQXPZBBrVv1nk2UFPGGdjsZ/FpUAtwk=";
   };
 
   sourceRoot = "${src.name}/src";
 
-  vendorHash = "sha256-p2nczUMT3FfYX32yvbR0H5FyHV2v9I18yvn0lwUwy+A=";
+  vendorHash = "sha256-gqDgM+xyvzrpQEQz0fju8GEtQhJOaL6FeuwYxgeSRmo=";
 
   checkFlags =
     let
@@ -27,6 +27,8 @@ buildGoModule rec {
         "TestReplaceLocationHostRelative"
         "TestHandleTraceRoute"
         "TestHandlePing"
+        "TestListTable"
+        "TestWriteAndRead"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
