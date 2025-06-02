From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/99] python313Packages.httplib2: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:00 +0000
Message-ID: <413119.patch.4d6b739c7bb5@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/4d6b739c7bb58b0a867d8b7ba0517bb7a078bfaf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index f8e04b37146d..9a2201ae6969 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   mock,
   pyparsing,
+  pytest-cov-stub,
   pytest-forked,
   pytest-randomly,
   pytest-timeout,
@@ -26,15 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-76gdiRbF535CEaNXwNqsVeVc0dKglovMPQpGsOkbd/4=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" setup.cfg
-  '';
-
   propagatedBuildInputs = [ pyparsing ];
 
   nativeCheckInputs = [
     cryptography
     mock
+    pytest-cov-stub
     pytest-forked
     pytest-randomly
     pytest-timeout
