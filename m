From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pivy: switch to pypa builder
Date: Wed, 25 Sep 2024 16:27:33 +0000
Message-ID: <344470.patch.a8d08f26502b@nixpkgs.nixlore.dev>
In-Reply-To: <344470@nixpkgs.nixlore.dev>
References: <344470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344470/commits/a8d08f26502b9c4e8ae2f819ba7564ee6e74a13a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pivy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index 023ceaa91138..97c1991325ac 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pkgs,
   qtbase,
   qmake,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "pivy";
   version = "0.6.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coin3d";
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-wWM8eKTehWCIbRxxWkZ4YrYyeIJuzQaBOUMrW9a5MVo=";
   };
 
+  build-system = [ setuptools ];
+
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = with pkgs; [
