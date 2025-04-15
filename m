From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python313Packages.ailment: clean-up
Date: Tue, 15 Apr 2025 21:49:38 +0000
Message-ID: <398997.patch.fafa2258d518@nixpkgs.nixlore.dev>
In-Reply-To: <398997@nixpkgs.nixlore.dev>
References: <398997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398997/commits/fafa2258d5186840f53cc2e6ef57627962ea4cad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ailment/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix
index 260f0a270159..91c92594992a 100644
--- a/pkgs/development/python-modules/ailment/default.nix
+++ b/pkgs/development/python-modules/ailment/default.nix
@@ -6,7 +6,6 @@
   pyvex,
   setuptools,
   typing-extensions,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -35,12 +34,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ailment" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Angr Intermediate Language";
     homepage = "https://github.com/angr/ailment";
-    license = with licenses; [ bsd2 ];
+    license = licenses.bsd2;
     maintainers = with maintainers; [ fab ];
   };
 }
