From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immer: 0.8.0 -> 0.8.1; add update script
Date: Fri, 24 Jan 2025 17:53:23 +0000
Message-ID: <376457.patch.0805e5aaac13@nixpkgs.nixlore.dev>
In-Reply-To: <376457@nixpkgs.nixlore.dev>
References: <376457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376457/commits/0805e5aaac13c981ac8055f2c72a04b0c745aac2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immer/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immer/package.nix b/pkgs/by-name/im/immer/package.nix
index 9cc4aa2afd37..53c3ce4cba1c 100644
--- a/pkgs/by-name/im/immer/package.nix
+++ b/pkgs/by-name/im/immer/package.nix
@@ -1,25 +1,38 @@
 {
   lib,
   stdenv,
+  catch2,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "immer";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "arximboldi";
     repo = "immer";
-    rev = "v${version}";
-    hash = "sha256-R0C6hN50eyFSv10L/Q0tRdnUrRvze+eRXPrlAQsddYY=";
+    tag = "v${version}";
+    hash = "sha256-Tyj2mNyLhrcFNQEn4xHC8Gz7/jtA4Dnkjtk8AAXJEw8=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    catch2
+  ];
+
+  strictDeps = true;
+
   dontBuild = true;
   dontUseCmakeBuildDir = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Postmodern immutable and persistent data structures for C++ — value semantics at scale";
     homepage = "https://sinusoid.es/immer";
