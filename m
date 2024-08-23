From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etebase-server: drop python override, pydantic_1..
Date: Fri, 23 Aug 2024 08:13:33 +0000
Message-ID: <336721.patch.f3e32cf5fcb3@nixpkgs.nixlore.dev>
In-Reply-To: <336721@nixpkgs.nixlore.dev>
References: <336721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336721/commits/f3e32cf5fcb30723b3f4e9b2c0aadaff6d27cdaa
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...upstream has updated its requirements in the latest
release and it now only works with current pydantic.
---
 pkgs/servers/etebase/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index dc13d441b850..e9503ecfe167 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -7,15 +7,7 @@
 , nixosTests
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      pydantic = super.pydantic_1;
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "etebase-server";
   version = "0.14.2";
 
@@ -30,7 +22,7 @@ python.pkgs.buildPythonApplication rec {
 
   doCheck = false;
 
-  propagatedBuildInputs = with python.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     aiofiles
     django_4
     fastapi
@@ -56,9 +48,9 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   passthru.updateScript = nix-update-script {};
-  passthru.python = python;
+  passthru.python = python3;
   # PYTHONPATH of all dependencies used by the package
-  passthru.pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
+  passthru.pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
   passthru.tests = {
     nixosTest = nixosTests.etebase-server;
   };
