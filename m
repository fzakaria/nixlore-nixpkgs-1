From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysolcast: relax isodate
Date: Tue, 04 Mar 2025 08:40:51 +0000
Message-ID: <386948.patch.fd08a22f9f94@nixpkgs.nixlore.dev>
In-Reply-To: <386948@nixpkgs.nixlore.dev>
References: <386948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386948/commits/fd08a22f9f94ca2a259a876bc63acfbda0c35090
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysolcast/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysolcast/default.nix b/pkgs/development/python-modules/pysolcast/default.nix
index c6765f1a7c59..48478ca5d676 100644
--- a/pkgs/development/python-modules/pysolcast/default.nix
+++ b/pkgs/development/python-modules/pysolcast/default.nix
@@ -27,7 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-x91QVCDPjfC8rCVam/mrc8HP84ONa2/mJtSV64hrilc=";
   };
 
-  pythonRelaxDeps = [ "responses" ];
+  pythonRelaxDeps = [
+    "isodate"
+    "responses"
+  ];
 
   build-system = [
     poetry-core
@@ -52,7 +55,7 @@ buildPythonPackage rec {
     description = "Python library for interacting with the Solcast API";
     homepage = "https://github.com/mcaulifn/solcast";
     changelog = "https://github.com/mcaulifn/solcast/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }
