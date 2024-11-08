From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pysnow: fix deps, unbreak
Date: Fri, 08 Nov 2024 12:10:38 +0000
Message-ID: <354464.patch.0465be1b8f0e@nixpkgs.nixlore.dev>
In-Reply-To: <354464@nixpkgs.nixlore.dev>
References: <354464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354464/commits/0465be1b8f0e6e2f72a0073efc3373c8b4e9f9ee
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysnow/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pysnow/default.nix b/pkgs/development/python-modules/pysnow/default.nix
index f69e18f43137..41c8764639c0 100644
--- a/pkgs/development/python-modules/pysnow/default.nix
+++ b/pkgs/development/python-modules/pysnow/default.nix
@@ -9,6 +9,7 @@
   poetry-core,
   python-magic,
   pytz,
+  six,
   pytestCheckHook,
   requests-oauthlib,
 }:
@@ -25,6 +26,8 @@ buildPythonPackage rec {
     hash = "sha256-nKOPCkS2b3ObmBnk/7FTv4o4vwUX+tOtZI5OQQ4HSTY=";
   };
 
+  pythonRelaxDeps = [ "requests-oauthlib" ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
@@ -32,6 +35,7 @@ buildPythonPackage rec {
     ijson
     python-magic
     pytz
+    six
     requests-oauthlib
   ];
 
