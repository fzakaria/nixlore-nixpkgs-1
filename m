From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystatgrab: re-enable darwin tests
Date: Wed, 09 Jul 2025 20:24:13 +0000
Message-ID: <423886.patch.41ce182e6a6c@nixpkgs.nixlore.dev>
In-Reply-To: <423886@nixpkgs.nixlore.dev>
References: <423886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423886/commits/41ce182e6a6cde31de65e64c1f31824b06d3bb58
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystatgrab/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystatgrab/default.nix b/pkgs/development/python-modules/pystatgrab/default.nix
index 904de7a783ca..9f3436fbcb48 100644
--- a/pkgs/development/python-modules/pystatgrab/default.nix
+++ b/pkgs/development/python-modules/pystatgrab/default.nix
@@ -38,9 +38,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "statgrab" ];
 
-  # Tests don't work on darwin due to seg fault
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   meta = with lib; {
     description = "Python bindings for libstatgrab";
     homepage = "https://github.com/libstatgrab/pystatgrab";
