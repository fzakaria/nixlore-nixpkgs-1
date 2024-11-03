From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foundationdb: allow using any msgpack-cxx version
Date: Sun, 03 Nov 2024 14:28:30 +0000
Message-ID: <353400.patch.29402375e38e@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400/commits/29402375e38e07f1dcee5f98da90f4e1515e3a6b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index 287809a451d7..015177d558c0 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -86,6 +86,12 @@ let
 
         inherit patches;
 
+        # allow using any msgpack-cxx version
+        postPatch = ''
+          substituteInPlace cmake/GetMsgpack.cmake \
+            --replace-warn 'find_package(msgpack-cxx 6 QUIET CONFIG)' 'find_package(msgpack-cxx QUIET CONFIG)'
+        '';
+
         # the install phase for cmake is pretty wonky right now since it's not designed to
         # coherently install packages as most linux distros expect -- it's designed to build
         # packaged artifacts that are shipped in RPMs, etc. we need to add some extra code to
