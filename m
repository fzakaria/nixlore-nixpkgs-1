From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] Avoid top-level `with ...;` in pkgs/development/tools/cppclean/default.nix
Date: Mon, 25 Mar 2024 21:35:11 +0000
Message-ID: <299022.patch.21d98c70ae4f@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/21d98c70ae4f393937370583859d5ec5721f7c28
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cppclean/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
index d48e21fffb5d..c40da6c29433 100644
--- a/pkgs/development/tools/cppclean/default.nix
+++ b/pkgs/development/tools/cppclean/default.nix
@@ -1,6 +1,9 @@
 { lib, fetchFromGitHub, python3Packages }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers platforms;
+  inherit (python3Packages) buildPythonApplication;
+in
 
 buildPythonApplication rec {
   pname = "cppclean";
@@ -21,7 +24,7 @@ buildPythonApplication rec {
     ./test.bash
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Finds problems in C++ source that slow development of large code bases";
     mainProgram = "cppclean";
     homepage    = "https://github.com/myint/cppclean";
