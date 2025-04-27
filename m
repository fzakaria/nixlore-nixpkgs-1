From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ratarmountcore: fix build
Date: Sun, 27 Apr 2025 08:00:30 +0000
Message-ID: <402229.patch.ad44a2ab81e2@nixpkgs.nixlore.dev>
In-Reply-To: <402229@nixpkgs.nixlore.dev>
References: <402229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402229/commits/ad44a2ab81e27fbf74c32083f08cd13a1fbce64a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmountcore/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index eae5a61d679e..e8b732b62767 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -2,12 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fsspec,
   indexed-gzip,
   indexed-zstd,
   libarchive-c,
   pytestCheckHook,
   python-xz,
   pythonOlder,
+  writableTmpDirAsHomeHook,
   rapidgzip,
   rarfile,
   setuptools,
@@ -54,6 +56,8 @@ buildPythonPackage rec {
     pytestCheckHook
     zstandard
     zstd
+    fsspec
+    writableTmpDirAsHomeHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "ratarmountcore" ];
@@ -73,6 +77,8 @@ buildPythonPackage rec {
     "test_file_versions"
     "test_stream_compressed"
     "test_chimera_file"
+    "test_URLContextManager"
+    "test_URL"
   ];
 
   meta = with lib; {
