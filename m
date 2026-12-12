From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python315: 3.15.2 -> 3.15.3
Date: Sat, 12 Dec 2026 15:19:22 +0000
Message-ID: <601400.patch.05c4409a16a3@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/05c4409a16a31c807ff32e3c17b09a724ffc7c7f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151922.MVhPbOjsYg61_od_ZI_66PsbgXAl6OwngJxKzeCa_B4@z>

https://docs.python.org/release/3.15.3/whatsnew/changelog.html

Fixes:
CVE-2026-107784, CVE-2026-113351, CVE-2026-115506, CVE-2026-115559,
CVE-2026-115791, CVE-2026-116566, CVE-2026-117610, CVE-2026-118370,
CVE-2026-124249, CVE-2026-124317, CVE-2026-124851, CVE-2026-128241,
CVE-2026-134703, CVE-2026-16052
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 2be478f5141f..bf8c157aabc4 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -397,7 +397,7 @@ stdenv.mkDerivation (finalAttrs: {
     # errors.
     ./virtualenv-permissions.patch
   ]
-  ++ optionals (pythonAtLeast "3.13") [
+  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.15") [
     ./3.13/virtualenv-permissions.patch
   ]
   ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 8ddce68bd172..34899c3ad595 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -79,10 +79,10 @@
       sourceVersion = {
         major = "3";
         minor = "15";
-        patch = "2";
+        patch = "3";
         suffix = "";
       };
-      hash = "sha256-i1U20oAULs9s3+FdEqIbocZeMAu/eyio0M24SVdXl94=";
+      hash = "sha256-VmYvmqQQ4Ed5d7IdzaX4GITl4Ag8kV5yWdL0zN5Psag=";
       inherit passthruFun;
     };
 
