From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/67] Avoid top-level `with ...;` in pkgs/development/tools/cppclean/default.nix
Date: Tue, 19 Mar 2024 23:08:01 +0000
Message-ID: <297289.patch.adcb83e0a1c3@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/adcb83e0a1c3f00253b9452feacc46d5d0faad4f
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
