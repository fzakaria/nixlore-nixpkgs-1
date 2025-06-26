From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] btlejack: use callPackage
Date: Thu, 26 Jun 2025 18:49:31 +0000
Message-ID: <420313.patch.214fb8c6d39d@nixpkgs.nixlore.dev>
In-Reply-To: <420313@nixpkgs.nixlore.dev>
References: <420313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420313/commits/214fb8c6d39dd6aec976018cef5286237f35a860
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/btlejack/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/btlejack/default.nix b/pkgs/applications/radio/btlejack/default.nix
index b4e6e30961bb..166cd407d0e0 100644
--- a/pkgs/applications/radio/btlejack/default.nix
+++ b/pkgs/applications/radio/btlejack/default.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchFromGitHub,
-  pyserial,
-  halo,
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "btlejack";
   version = "2.1.1";
 
@@ -22,8 +20,8 @@ buildPythonApplication rec {
   '';
 
   propagatedBuildInputs = [
-    pyserial
-    halo
+    python3Packages.pyserial
+    python3Packages.halo
   ];
 
   meta = with lib; {
