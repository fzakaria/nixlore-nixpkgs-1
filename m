From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/74] metis: add a checkPhase, since upstream has no CTest integration
Date: Fri, 30 May 2025 07:00:19 +0000
Message-ID: <412266.patch.a72cf1fbe45d@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/a72cf1fbe45da5b6835a8527819a161a52e98b5a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed by grepping every CMakeLists.txt in the tree: no
enable_testing()/add_test() anywhere. Upstream does check in real test
graphs under graphs/, so run gpmetis/graphchk against one of them and
assert sane output (graphchk's own validity message, one partition-id
line per vertex, each in range) instead of fabricating nothing.
Deliberately doesn't assert the exact edgecut, since that's not a
stable invariant across compilers/seeds.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/me/metis/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index 75af059aa029..6ff123644d63 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -50,6 +50,24 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
   ];
 
+  # Upstream's CMakeLists.txt registers no CTest tests at all, so exercise
+  # gpmetis and graphchk by hand against one of the graphs checked into
+  # upstream's own repo.
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./programs/graphchk ../graphs/4elt.graph | grep -q "format of the graph is correct"
+
+    ./programs/gpmetis ../graphs/4elt.graph 8
+    [ "$(wc -l < ../graphs/4elt.graph.part.8)" = "15606" ]
+    awk '$1 < 0 || $1 > 7 { exit 1 }' ../graphs/4elt.graph.part.8
+    rm -f ../graphs/4elt.graph.part.8
+
+    runHook postCheck
+  '';
+
   # Upstream's own CMakeLists.txt never exports a CMake package-config file
   # (just a bare `install(TARGETS metis ...)`, no `install(EXPORT ...)` and
   # no Config.cmake of any kind), so `find_package(METIS)` can't find this
