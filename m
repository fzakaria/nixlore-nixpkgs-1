From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pillow-heif: remove -Werror
Date: Fri, 20 Dec 2024 10:55:08 +0000
Message-ID: <366771.patch.ece849cc7721@nixpkgs.nixlore.dev>
In-Reply-To: <366771@nixpkgs.nixlore.dev>
References: <366771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366771/commits/ece849cc77210b1397c93d4485d2cbedce0010ac
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang fails due a warning switching `-Ofast` -> `-O3` while building
with `-Werror`.
---
 pkgs/development/python-modules/pillow-heif/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index caa81ce9720b..e82da56c95b4 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
+    substituteInPlace setup.py \
+      --replace-warn ', "-Werror"' ""
   '';
 
   nativeBuildInputs = [
@@ -60,9 +62,6 @@ buildPythonPackage rec {
   ];
 
   env = {
-    # clang-16: error: argument unused during compilation: '-fno-strict-overflow'
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
-
     RELEASE_FULL_FLAG = 1;
   };
 
