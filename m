From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python313Packages.hikari-crescent: fix build
Date: Sat, 01 Feb 2025 08:22:30 +0000
Message-ID: <378470.patch.9c8723ea4536@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/9c8723ea4536877a774be889280958120c8a5c3f
X-GitHub-Login: fabaff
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
