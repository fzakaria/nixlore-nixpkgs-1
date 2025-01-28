From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.cppyy-cling: fix DarwinTools dependency
Date: Tue, 28 Jan 2025 10:32:38 +0000
Message-ID: <377524.patch.aeb8ea2365e7@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/aeb8ea2365e7ee5635aacf9176d469c40d858eec
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy-cling/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
index 539953d938c7..a6408c27233e 100644
--- a/pkgs/development/python-modules/cppyy-cling/default.nix
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -37,7 +37,9 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cmake
-  ];
+  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+  ]);
 
   propagatedBuildInputs = [
     setuptools
@@ -45,9 +47,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     zlib
-  ] ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.DarwinTools
-  ]);
+  ];
 
   patches = [
     ./cling-setup.patch
