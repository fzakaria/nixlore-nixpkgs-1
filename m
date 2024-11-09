From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: update references to `nix-review` to `nixpkgs-review`
Date: Sat, 09 Nov 2024 11:38:15 +0000
Message-ID: <354747.patch.767b9c38e68d@nixpkgs.nixlore.dev>
In-Reply-To: <354747@nixpkgs.nixlore.dev>
References: <354747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354747/commits/767b9c38e68d1aa08c7226a122a6e10cf3be16cf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-review/package.nix          | 2 +-
 pkgs/development/python-modules/aiofile/default.nix | 2 +-
 pkgs/tools/package-management/nix/README.md         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index a0036d6fa758..e7aebeff6093 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication rec {
     [
       "--prefix PATH : ${lib.makeBinPath binPath}"
       "--set-default NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
-      # we don't have any runtime deps but nix-review shells might inject unwanted dependencies
+      # we don't have any runtime deps but nixpkgs-review shells might inject unwanted dependencies
       "--unset PYTHONPATH"
     ];
 
diff --git a/pkgs/development/python-modules/aiofile/default.nix b/pkgs/development/python-modules/aiofile/default.nix
index 0ed8b3fa7a34..0f9b5966805e 100644
--- a/pkgs/development/python-modules/aiofile/default.nix
+++ b/pkgs/development/python-modules/aiofile/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aiofile" ];
 
   disabledTests = [
-    # Tests (SystemError) fails randomly during nix-review
+    # Tests (SystemError) fails randomly during nixpkgs-review
     "test_async_open_fp"
     "test_async_open_iter_chunked"
     "test_async_open_iter_chunked"
diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
index 968eae026f1b..0b87fdf1088b 100644
--- a/pkgs/tools/package-management/nix/README.md
+++ b/pkgs/tools/package-management/nix/README.md
@@ -11,7 +11,7 @@ Alternatively, you can request access to the Nix community builder for all platf
 To build all dependent packages, use:
 
 ```
-nix-review pr <your-pull-request>
+nixpkgs-review pr <your-pull-request>
 ```
 
 And to build all important NixOS tests, run:
