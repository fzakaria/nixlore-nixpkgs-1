From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pcbnewtransition: fix Python 3.12 build
Date: Tue, 20 Aug 2024 18:10:59 +0000
Message-ID: <336124.patch.7042d94f6405@nixpkgs.nixlore.dev>
In-Reply-To: <336124@nixpkgs.nixlore.dev>
References: <336124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336124/commits/7042d94f640520d444b7a81da1543cea1a5273c2
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, pcbnewtransition couldn't build. It would fail with
this issue already reported (and fixed!) upstream: https://github.com/yaqwsx/pcbnewTransition/issues/6

This is a blocker to get kikit building on Python 3.12:
https://github.com/NixOS/nixpkgs/issues/325220
---
 pkgs/development/python-modules/pcbnewtransition/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pcbnewtransition/default.nix b/pkgs/development/python-modules/pcbnewtransition/default.nix
index 03fc11db5925..79e2ef3d1624 100644
--- a/pkgs/development/python-modules/pcbnewtransition/default.nix
+++ b/pkgs/development/python-modules/pcbnewtransition/default.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage rec {
   pname = "pcbnewtransition";
-  version = "0.4.1";
+  version = "0.4.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "pcbnewTransition";
     inherit version;
-    hash = "sha256-+mRExuDuEYxSSlrkEjSyPK+RRJZo+YJH7WnUVfjblRQ=";
+    hash = "sha256-fFOzL80m92PcF9SC6NZ69OUuEJn1sl+mWVFjRorhS4M=";
   };
 
   propagatedBuildInputs = [ kicad ];
