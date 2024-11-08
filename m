From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python313Packages.coreapi: disable
Date: Fri, 08 Nov 2024 22:49:29 +0000
Message-ID: <354627.patch.407bf75ac5b8@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/407bf75ac5b8637a31f43c91eb5d47713f447c37
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consumer of the retired cgi module. The upstream project is also
archived.
---
 pkgs/development/python-modules/coreapi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/coreapi/default.nix b/pkgs/development/python-modules/coreapi/default.nix
index d620f6fb4e22..f70b8a73a65e 100644
--- a/pkgs/development/python-modules/coreapi/default.nix
+++ b/pkgs/development/python-modules/coreapi/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonAtLeast,
   django,
   coreschema,
   itypes,
@@ -15,6 +16,9 @@ buildPythonPackage rec {
   version = "2.3.3";
   format = "setuptools";
 
+  # cgi module was removed in 3.13, upstream repo archived since 2019
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     repo = "python-client";
     owner = "core-api";
