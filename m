From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.hypothesis: remove enum34
Date: Wed, 12 Mar 2025 15:26:33 +0000
Message-ID: <389263.patch.79ea09f21feb@nixpkgs.nixlore.dev>
In-Reply-To: <389263@nixpkgs.nixlore.dev>
References: <389263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389263/commits/79ea09f21feb440ac22cd03753e07e18c674b153
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/hypothesis/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python2-modules/hypothesis/default.nix b/pkgs/development/python2-modules/hypothesis/default.nix
index ed9e049bc955..955cb63aee19 100644
--- a/pkgs/development/python2-modules/hypothesis/default.nix
+++ b/pkgs/development/python2-modules/hypothesis/default.nix
@@ -2,10 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  isPy3k,
   attrs,
   coverage,
-  enum34,
   pexpect,
   doCheck ? true,
   pytest,
@@ -38,7 +36,7 @@ buildPythonPackage rec {
     attrs
     coverage
     sortedcontainers
-  ] ++ lib.optional (!isPy3k) enum34;
+  ];
 
   nativeCheckInputs = [
     pytest
