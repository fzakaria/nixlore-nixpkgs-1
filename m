From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.circus: fix tests on darwin
Date: Sat, 18 Nov 2023 10:11:45 +0000
Message-ID: <268271.patch.0d7b6f9064e6@nixpkgs.nixlore.dev>
In-Reply-To: <268271@nixpkgs.nixlore.dev>
References: <268271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268271/commits/0d7b6f9064e606a802ebedf883ac49474cf7fc92
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/circus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
index 90cf6a4be7f7..95d29a4401bc 100644
--- a/pkgs/development/python-modules/circus/default.nix
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , flit-core
@@ -34,6 +35,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  # On darwin: Too many open files
+  preCheck = lib.optionalString stdenv.isDarwin ''
+    ulimit -n 1024
+  '';
+
   disabledTests = [
     # these tests raise circus.tests.support.TimeoutException
     "test_reload1"
