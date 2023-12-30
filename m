From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beam.interpreters: Propagate errors
Date: Sat, 30 Dec 2023 00:48:36 +0000
Message-ID: <277636.patch.93986984b344@nixpkgs.nixlore.dev>
In-Reply-To: <277636@nixpkgs.nixlore.dev>
References: <277636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277636/commits/93986984b344a888f1b1ff617d14b8fc2d342c22
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see repetition that caused https://github.com/NixOS/nixpkgs/pull/276984 and tried to reduce it
---
 pkgs/top-level/beam-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 7ed0f2c65c5e..96930030fbc9 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -1,4 +1,5 @@
 { lib
+, pkgs
 , beam
 , callPackage
 , wxGTK32
@@ -18,10 +19,10 @@ let
   versionLoop = f: lib.lists.foldr (version: acc: (f version) // acc) { } versionAvailables;
 
   interpretersAliases = versionLoop (version: {
-    "erlangR${version}" = self.interpreters."erlang_${version}";
-    "erlangR${version}_odbc" = self.interpreters."erlang_${version}_odbc";
-    "erlangR${version}_javac" = self.interpreters."erlang_${version}_javac";
-    "erlangR${version}_odbc_javac" = self.interpreters."erlang_${version}_odbc_javac";
+    "erlangR${version}" = self.interpreters."erlang_${version}" or pkgs."erlang_${version}";
+    "erlangR${version}_odbc" = self.interpreters."erlang_${version}_odbc" or (throw "${pkgs."erlang_${version}"} is available ?");
+    "erlangR${version}_javac" = self.interpreters."erlang_${version}_javac" or (throw "${pkgs."erlang_${version}"} is available ?");
+    "erlangR${version}_odbc_javac" = self.interpreters."erlang_${version}_odbc_javac" or (throw "${pkgs."erlang_${version}"} is available ?");
   });
 
   packagesAliases = versionLoop (version: { "erlangR${version}" = self.packages."erlang_${version}"; });
