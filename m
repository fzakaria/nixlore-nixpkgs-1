From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.sfepy: mark as broken on darwin
Date: Tue, 21 May 2024 06:33:01 +0000
Message-ID: <313314.patch.6214e768ede4@nixpkgs.nixlore.dev>
In-Reply-To: <313314@nixpkgs.nixlore.dev>
References: <313314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313314/commits/6214e768ede46865b1a77221ea064feafcd7f848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sfepy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 8e2c18fb1e62..2ef05896f797 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -16,6 +16,7 @@
 , pyvista
 , pytest
 , pythonOlder
+, stdenv
 }:
 
 buildPythonPackage rec {
@@ -76,5 +77,6 @@ buildPythonPackage rec {
     description = "Simple Finite Elements in Python";
     license = licenses.bsd3;
     maintainers = with maintainers; [ wd15 ];
+    broken = stdenv.isDarwin;
   };
 }
