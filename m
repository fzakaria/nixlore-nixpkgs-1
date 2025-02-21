From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timescaledb-parallel-copy: 0.4.0 -> 0.9.0
Date: Fri, 21 Feb 2025 14:31:38 +0000
Message-ID: <383957.patch.da397a286e1c@nixpkgs.nixlore.dev>
In-Reply-To: <383957@nixpkgs.nixlore.dev>
References: <383957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383957/commits/da397a286e1cde87a8d584370de130a2ddd194b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/timescaledb-parallel-copy/package.nix  | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix b/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
index deadaced8f6e..cdcade4621ef 100644
--- a/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
+++ b/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
@@ -2,20 +2,41 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "timescaledb-parallel-copy";
-  version = "0.4.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb-parallel-copy";
     tag = "v${version}";
-    hash = "sha256-HxaGKJnLZjPPJXoccAx0XUsCrZiG09c40zeSbHYXm04=";
+    hash = "sha256-vd+2KpURyVhcVf2ESHcyZLJCw+z+WbnTJX9Uy4ZAPoE=";
   };
 
-  vendorHash = "sha256-muxtr80EjnRoHG/TCEQwrBwlnARsfqWoYlR0HavMe6U=";
+  vendorHash = "sha256-MRso2uihMUc+rLwljwZZR1+1cXADCNg+JUpRcRU918g=";
+
+  checkFlags =
+    let
+      # need Docker daemon
+      skippedTests = [
+        "TestWriteDataToCSV"
+        "TestErrorAtRow"
+        "TestErrorAtRowWithHeader"
+        "TestWriteReportProgress"
+        "TestFailedBatchHandler"
+        "TestFailedBatchHandlerFailure"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "-version";
 
   meta = {
     description = "Bulk, parallel insert of CSV records into PostgreSQL";
