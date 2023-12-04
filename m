From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammar: ensure enough space when updating id of shared lib on Darwin
Date: Mon, 04 Dec 2023 04:16:06 +0000
Message-ID: <271974.patch.c7908050488a@nixpkgs.nixlore.dev>
In-Reply-To: <271974@nixpkgs.nixlore.dev>
References: <271974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271974/commits/c7908050488af07b901ce984f1fc96154c3a7735
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/grammar.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
index ce46e3623bae..6deba19361cc 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
@@ -23,8 +23,13 @@ stdenv.mkDerivation ({
 
   nativeBuildInputs = lib.optionals generate [ nodejs tree-sitter ];
 
-  CFLAGS = [ "-Isrc" "-O2" ];
-  CXXFLAGS = [ "-Isrc" "-O2" ];
+  env = {
+    CFLAGS = toString [ "-Isrc" "-O2" ];
+    CXXFLAGS = toString [ "-Isrc" "-O2" ];
+  } // lib.optionalAttrs stdenv.isDarwin {
+    # Ensure that there is enough space to update the install names of the output on Darwin.
+    NIX_LDFLAGS = "-headerpad_max_install_names";
+  };
 
   stripDebugList = [ "parser" ];
 
