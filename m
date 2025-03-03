From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hikari-crescent: fix build
Date: Mon, 03 Mar 2025 00:15:54 +0000
Message-ID: <386516.patch.63123d3574ed@nixpkgs.nixlore.dev>
In-Reply-To: <386516@nixpkgs.nixlore.dev>
References: <386516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386516/commits/63123d3574ed0cde00e99c779f53fb6c2608ac49
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari-crescent/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/hikari-crescent/default.nix b/pkgs/development/python-modules/hikari-crescent/default.nix
index 74825dcd5f31..f3a296d12712 100644
--- a/pkgs/development/python-modules/hikari-crescent/default.nix
+++ b/pkgs/development/python-modules/hikari-crescent/default.nix
@@ -31,12 +31,6 @@ buildPythonPackage rec {
     sigparse
   ];
 
-  postPatch = ''
-    # pythonRelaxDepsHook did not work
-    substituteInPlace pyproject.toml \
-      --replace-fail 'hikari = "==' 'hikari = ">='
-  '';
-
   pythonImportsCheck = [ "crescent" ];
 
   nativeCheckInputs = [
