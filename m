From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.sourmash: specify stdenv with bulidPython*.override
Date: Sun, 03 Dec 2023 23:25:13 +0000
Message-ID: <271947.patch.f76df4f8cf7d@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/f76df4f8cf7ddece4d438d39dd17c81f4f91133c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sourmash/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
index 12174d9862a2..d4be34317de1 100644
--- a/pkgs/development/python-modules/sourmash/default.nix
+++ b/pkgs/development/python-modules/sourmash/default.nix
@@ -24,14 +24,12 @@ let
   stdenv' =
     if stdenv.hostPlatform.isDarwin then overrideSDK stdenv { darwinMinVersion = "10.14"; } else stdenv;
 in
-buildPythonPackage rec {
+buildPythonPackage.override { stdenv = stdenv'; } rec {
   pname = "sourmash";
   version = "4.8.12";
   pyproject = true;
   disabled = pythonOlder "3.9";
 
-  stdenv = stdenv';
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-M/0Z+yVwoDxN1wSM0yqurUl2AKAIDNZV5nvRy8bwBSQ=";
