From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] autoraise: remove `apple-sdk.privateFrameworksHook`
Date: Sun, 26 Jan 2025 23:52:32 +0000
Message-ID: <377168.patch.9ec15d1fd5ca@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/9ec15d1fd5ca21fedbfa89b31f418e504627b77b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile works fine as long as you specify the old C++ standard and
tell it that SkyLight is there. (Actually, it can find SkyLight all by
itself, even inside the sandbox, but this guards against hypothetical
future sandbox tightening and cross‐compilation scenarios…)
---
 pkgs/by-name/au/autoraise/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 9f0f1a19aa86..d1aed3369315 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  apple-sdk,
 }:
 stdenv.mkDerivation rec {
   pname = "autoraise";
@@ -15,15 +14,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-OsvmNHpQ46+cWkR4Nz/9oIgSFSWLfCwZnAnRKRiNm5E=";
   };
 
-  buildInputs = [
-    apple-sdk.privateFrameworksHook
+  makeTargets = [ "AutoRaise.app" ];
+
+  makeFlags = [
+    "SKYLIGHT_AVAILABLE=1"
+    "CXXFLAGS=-std=c++03"
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    $CXX -std=c++03 -fobjc-arc -D"NS_FORMAT_ARGUMENT(A)=" -D"SKYLIGHT_AVAILABLE=1" -o AutoRaise AutoRaise.mm -framework AppKit -framework SkyLight
-    bash create-app-bundle.sh
-    runHook postBuild
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail g++ '$(CXX)'
   '';
 
   installPhase = ''
@@ -34,6 +33,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "AutoRaise (and focus) a window when hovering over it with the mouse";
     homepage = "https://github.com/sbmpost/AutoRaise";
