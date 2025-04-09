From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patroni: use writableTmpDirAsHomeHook
Date: Wed, 09 Apr 2025 11:57:13 +0000
Message-ID: <397345.patch.54bba70093cd@nixpkgs.nixlore.dev>
In-Reply-To: <397345@nixpkgs.nixlore.dev>
References: <397345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397345/commits/54bba70093cd91d261117da2c5f229421be60d13
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patroni/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
index ef325297e542..920d003f3558 100644
--- a/pkgs/by-name/pa/patroni/package.nix
+++ b/pkgs/by-name/pa/patroni/package.nix
@@ -5,6 +5,7 @@
   versionCheckHook,
   nixosTests,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -46,12 +47,10 @@ python3Packages.buildPythonApplication rec {
     pytest-cov
     requests
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
   versionCheckProgramArg = "--version";
 
-  # Fix tests by preventing them from writing to /homeless-shelter.
-  preCheck = "export HOME=$(mktemp -d)";
-
   __darwinAllowLocalNetworking = true;
 
   passthru = {
