From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite2: point to correct includedir in the .pc file
Date: Thu, 03 Apr 2025 13:36:37 +0000
Message-ID: <395765.patch.389438426075@nixpkgs.nixlore.dev>
In-Reply-To: <395765@nixpkgs.nixlore.dev>
References: <395765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395765/commits/389438426075977cacb23116dec43b32383ae4fc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMakeLists.txt assumes that the include headers will end up in the
same directory as the lib files. This is not the case in this derivation
since we separate out from dev making the emitted .pc file reference
nonexisting directory.
---
 pkgs/development/libraries/silgraphite/graphite2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index 7289820b60df..cef47a396da7 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     # support cross-compilation by using target readelf binary:
     substituteInPlace Graphite.cmake \
       --replace 'readelf' "${stdenv.cc.targetPrefix}readelf"
+
+    # headers are located in the dev output:
+    substituteInPlace CMakeLists.txt \
+      --replace-fail ' ''${CMAKE_INSTALL_PREFIX}/include' " ${placeholder "dev"}/include"
   '';
 
   cmakeFlags = lib.optionals static [
