From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam.packages.erlangR23: remove the attribute
Date: Tue, 26 Dec 2023 22:28:38 +0000
Message-ID: <276984.patch.30b9deac4f09@nixpkgs.nixlore.dev>
In-Reply-To: <276984@nixpkgs.nixlore.dev>
References: <276984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276984/commits/30b9deac4f09ece1e9d1a5c4b53e338999ebeead
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute fails the evaluation as it refers to non-existent
attribute:

    nix-repl> beam.packages.erlangR23
    ...
    error: attribute 'erlang_23' missing
---
 pkgs/top-level/beam-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 13c72324f9d6..06015d614e20 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -13,7 +13,7 @@ let
   self = beam;
 
   # Aliases added 2023-03-21
-  versionLoop = f: lib.lists.foldr (version: acc: (f version) // acc) { } [ "26" "25" "24" "23" ];
+  versionLoop = f: lib.lists.foldr (version: acc: (f version) // acc) { } [ "26" "25" "24" ];
 
   interpretersAliases = versionLoop (version: {
     "erlangR${version}" = self.interpreters."erlang_${version}";
