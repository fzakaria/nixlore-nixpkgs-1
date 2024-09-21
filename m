From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graphw00f: refactor
Date: Sat, 21 Sep 2024 05:49:07 +0000
Message-ID: <343431.patch.48991cb789c4@nixpkgs.nixlore.dev>
In-Reply-To: <343431@nixpkgs.nixlore.dev>
References: <343431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343431/commits/48991cb789c49641d985153d73f89d3995789783
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/graphw00f/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/graphw00f/default.nix b/pkgs/tools/security/graphw00f/default.nix
index 0cbe774695b4..bb5b3a36d56d 100644
--- a/pkgs/tools/security/graphw00f/default.nix
+++ b/pkgs/tools/security/graphw00f/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchFromGitHub
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -10,14 +11,12 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "dolevf";
-    repo = pname;
+    repo = "graphw00f";
     rev = "refs/tags/${version}";
     hash = "sha256-gM6I3TLCuVKO1dTHl2jrXtmLOv29pTqrV18nGW5TYFY=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    requests
-  ];
+  dependencies = with python3.pkgs; [ requests ];
 
   installPhase = ''
     runHook preInstall
@@ -28,11 +27,12 @@ python3.pkgs.buildPythonApplication rec {
 
     runHook postInstall
   '';
+
   meta = with lib; {
     description = "GraphQL Server Engine Fingerprinting utility";
-    mainProgram = "graphw00f";
     homepage = "https://github.com/dolevf/graphw00f";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "graphw00f";
   };
 }
