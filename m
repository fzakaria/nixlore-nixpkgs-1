From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/99] python313Packages.pymemcache: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:34 +0000
Message-ID: <413119.patch.45a93cc02fc1@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/45a93cc02fc18e193ec26066355784964d57184c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymemcache/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymemcache/default.nix b/pkgs/development/python-modules/pymemcache/default.nix
index 6f570f8d8306..69e96b77011c 100644
--- a/pkgs/development/python-modules/pymemcache/default.nix
+++ b/pkgs/development/python-modules/pymemcache/default.nix
@@ -4,6 +4,7 @@
   faker,
   fetchFromGitHub,
   mock,
+  pytest-cov-stub,
   pytestCheckHook,
   python-memcached,
   pythonOlder,
@@ -31,15 +32,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     faker
     mock
+    pytest-cov-stub
     pytestCheckHook
     python-memcached
     zstd
   ];
 
-  postPatch = ''
-    sed -i "/--cov/d" setup.cfg
-  '';
-
   disabledTests = lib.optionals stdenv.hostPlatform.is32bit [
     # test_compressed_complex is broken on 32-bit platforms
     # this can be removed on the next version bump
