From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pysvn: disable
Date: Tue, 13 May 2025 05:19:40 +0000
Message-ID: <406664.patch.a2629e55ba74@nixpkgs.nixlore.dev>
In-Reply-To: <406664@nixpkgs.nixlore.dev>
References: <406664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406664/commits/a2629e55ba74c26b87fdecfc182b5e68bef436be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysvn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index da2930e54190..efa04c42e8f1 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchurl,
   python,
+  pythonAtLeast,
   apr,
   aprutil,
   bash,
@@ -17,6 +18,8 @@ buildPythonPackage rec {
   version = "1.9.23";
   pyproject = false;
 
+  disabled = pythonAtLeast "3.13";
+
   src = fetchurl {
     url = "mirror://sourceforge/project/pysvn/pysvn/V${version}/pysvn-${version}.tar.gz";
     hash = "sha256-ABru1nng1RaYfZwe0Z0NxE90rU/J2h/BhzUnvgrasCk=";
