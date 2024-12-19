From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: unstable-2022-07-12 -> 0-unstable-2024-07-24
Date: Thu, 19 Dec 2024 21:25:09 +0000
Message-ID: <366637.patch.31b25d3f37e8@nixpkgs.nixlore.dev>
In-Reply-To: <366637@nixpkgs.nixlore.dev>
References: <366637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366637/commits/31b25d3f37e8fc32a598df8eb7523c21e2c8083d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/irc/solanum/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
index da41c55c7e7e..ed21b5ab0991 100644
--- a/pkgs/servers/irc/solanum/default.nix
+++ b/pkgs/servers/irc/solanum/default.nix
@@ -10,18 +10,19 @@
   pkg-config,
   sqlite,
   util-linux,
+  unstableGitUpdater,
   nixosTests,
 }:
 
 stdenv.mkDerivation rec {
   pname = "solanum";
-  version = "unstable-2022-07-12";
+  version = "0-unstable-2024-07-24";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
-    repo = pname;
-    rev = "860187d02895fc953de3475da07a7a06b9380254";
-    hash = "sha256-g8hXmxTfcPDmQ/cu4AI/iJfrhPLaQJEAeMdDhNDsVXs=";
+    repo = "solanum";
+    rev = "4e89f6603d63b2f8dfdec7a83161fb0343236349";
+    hash = "sha256-kUgB0Q+U6jx8Xyh1DSv8D7+Q9tC2wK3aaNt4At5chFQ=";
   };
 
   patches = [
@@ -68,7 +69,10 @@ stdenv.mkDerivation rec {
   #   make[4]: *** [Makefile:634: solanum] Error 1
   enableParallelInstalling = false;
 
-  passthru.tests = { inherit (nixosTests) solanum; };
+  passthru = {
+    tests = { inherit (nixosTests) solanum; };
+    updateScript = unstableGitUpdater { };
+  };
 
   meta = with lib; {
     description = "IRCd for unified networks";
