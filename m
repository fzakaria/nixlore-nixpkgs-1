From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.plasTeX: use tag from repository
Date: Fri, 20 Jun 2025 18:23:13 +0000
Message-ID: <418490.patch.23ba6de738c3@nixpkgs.nixlore.dev>
In-Reply-To: <418490@nixpkgs.nixlore.dev>
References: <418490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418490/commits/23ba6de738c32e9b328e020df6bcb3252cffbcdd
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the recently added tag instead of commit hash.
---
 pkgs/development/python-modules/plasTeX/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plasTeX/default.nix b/pkgs/development/python-modules/plasTeX/default.nix
index 407918ec4042..ca64ab1a130d 100644
--- a/pkgs/development/python-modules/plasTeX/default.nix
+++ b/pkgs/development/python-modules/plasTeX/default.nix
@@ -12,7 +12,7 @@
   jinja2,
   unidecode,
 }:
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "plasTeX";
   version = "3.1";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage {
   src = fetchFromGitHub {
     repo = "plastex";
     owner = "plastex";
-    rev = "193747318f7ebadd19eaaa1e9996da42a31a2697"; # The same as what is published on PyPi for version 3.1. See <https://github.com/plastex/plastex/issues/386>
+    tag = version;
     hash = "sha256-Muuin7n0aPOZwlUaB32pONy5eyIjtPNb4On5gC9wOcQ=";
   };
 
