From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] python3Packages.libmambapy: forward python to libmamba instead of pythonPackages
Date: Thu, 03 Apr 2025 15:25:10 +0000
Message-ID: <395785.patch.20c3c2b6abde@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/20c3c2b6abdea77f8c4157effbbbc2e988f30e76
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libmambapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
index abfae9c25c8f..624002f4cc33 100644
--- a/pkgs/development/python-modules/libmambapy/default.nix
+++ b/pkgs/development/python-modules/libmambapy/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  pythonPackages,
+  python,
   buildPythonPackage,
   cmake,
   ninja,
@@ -39,7 +39,7 @@ buildPythonPackage {
   };
 
   buildInputs = [
-    (libmamba.override { python3Packages = pythonPackages; })
+    (libmamba.override { python3 = python; })
     curl
     zstd
     bzip2
