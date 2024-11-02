From: "belamu" <nixpcks@612211124.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] signal-export: use built-system key
Date: Sat, 02 Nov 2024 10:56:16 +0000
Message-ID: <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086/commits/1bae375e38b8f6a0a0da953d2b48ecf2bc629b20
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the built-system key is specific to python packages and therefore preferable over the more general nativeBuildInputs

see https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1832644539
---
 pkgs/by-name/si/signal-export/package.nix              | 2 +-
 pkgs/development/python-modules/sqlcipher3/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index 003b2952bff4..28e6960ed459 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-QHTix56hdujxWr+pjCg6zu15tCB7YoDSzmNpWwWOHN0=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [
     pdm-backend
   ];
 
diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
index 2a8dfac69b9a..cf91ac2872c4 100644
--- a/pkgs/development/python-modules/sqlcipher3/default.nix
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage {
     hash = "sha256-4w/1jWTdQ+Gezt3RARahonrR2YiMxCRcdfK9qbA4Tnc=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
