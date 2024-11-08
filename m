From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python313Packages.cython_0: disable
Date: Fri, 08 Nov 2024 22:48:27 +0000
Message-ID: <354627.patch.a0c33425f12e@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/a0c33425f12ecdfc3c456ff2d0d801a161e59eca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/0.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index a484892c0040..8362d6e322ca 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -7,6 +7,7 @@
   setuptools,
   python,
   pkg-config,
+  pythonAtLeast,
   gdb,
   numpy,
   ncurses,
@@ -35,6 +36,9 @@ buildPythonPackage rec {
   version = "0.29.36";
   pyproject = true;
 
+  # error: too few arguments to function '_PyLong_AsByteArray'
+  disabled = pythonAtLeast "3.13";
+
   src = fetchPypi {
     pname = "Cython";
     inherit version;
