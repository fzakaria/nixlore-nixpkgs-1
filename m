From: "Johannes Rosenberger" <johannes@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openlp: build with hydra
Date: Sun, 26 May 2024 16:15:51 +0000
Message-ID: <314882.patch.32ac1e6bb055@nixpkgs.nixlore.dev>
In-Reply-To: <314882@nixpkgs.nixlore.dev>
References: <314882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314882/commits/32ac1e6bb055e3a4f6a7bbf6abaacca023f36841
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openlp/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/openlp/default.nix b/pkgs/applications/misc/openlp/default.nix
index de263efc6983..52a16a990d51 100644
--- a/pkgs/applications/misc/openlp/default.nix
+++ b/pkgs/applications/misc/openlp/default.nix
@@ -31,7 +31,7 @@ let
   baseLib = pythonPackages.callPackage ./lib.nix { };
 in mkDerivation {
   pname = baseLib.pname + lib.optionalString (pdfSupport && presentationSupport && vlcSupport) "-full";
-  inherit (baseLib) version src;
+  inherit (baseLib) version src meta;
 
   nativeBuildInputs = [ python3Packages.wrapPython wrapGAppsHook3 ];
   buildInputs = [ qtbase ];
@@ -72,10 +72,6 @@ in mkDerivation {
     wrapPythonPrograms
   '';
 
-  meta = baseLib.meta // {
-    hydraPlatforms = [ ]; # this is only the wrapper; baseLib gets built
-  };
-
   passthru = {
     inherit baseLib;
   };
