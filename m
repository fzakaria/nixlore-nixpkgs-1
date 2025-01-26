From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-graphviz: update source hash
Date: Sun, 26 Jan 2025 20:26:30 +0000
Message-ID: <377108.patch.91810cb8b627@nixpkgs.nixlore.dev>
In-Reply-To: <377108@nixpkgs.nixlore.dev>
References: <377108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377108/commits/91810cb8b6278d2e09249228603dcfcee60c059e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag was force pushed.  Diff looks harmless:

diff --git 1/nix/store/ng7d6w5n1vm09wrvzffv5fb68zvc2vrx-source/Cargo.toml 2/nix/store/alwq97v5w3j7g0prxdj8s0agmic4crly-source/Cargo.toml
index 953121e..b1b81ef 100644
--- 1/nix/store/ng7d6w5n1vm09wrvzffv5fb68zvc2vrx-source/Cargo.toml
+++ 2/nix/store/alwq97v5w3j7g0prxdj8s0agmic4crly-source/Cargo.toml
@@ -1,6 +1,6 @@
 [package]
 name = "mdbook-graphviz"
-version = "0.2.0"
+version = "0.2.1"
 authors = ["Dylan Owen <dyltotheo@gmail.com>"]
 description = "mdbook preprocessor to add graphviz support"
 readme = "Readme.md"
---
 pkgs/tools/text/mdbook-graphviz/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mdbook-graphviz/default.nix b/pkgs/tools/text/mdbook-graphviz/default.nix
index 5cc71d2871ae..00bc5e50c8b4 100644
--- a/pkgs/tools/text/mdbook-graphviz/default.nix
+++ b/pkgs/tools/text/mdbook-graphviz/default.nix
@@ -14,8 +14,10 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "dylanowen";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-QLgTUQWfGoUV7L+nZKyO7yBYFi8/puikWkmDHQihc50=";
+    # Upstream has rewritten tags before:
+    # https://github.com/dylanowen/mdbook-graphviz/issues/180
+    rev = "6e368ad745934fb9e10f224cfc0dc15d4f6fa114";
+    hash = "sha256-f02SOyU5REm+uP4/vB/1yG9M0Vg8ShF2hj5NKuh0jLU=";
   };
 
   cargoHash = "sha256-cMCNZ8Ezp7bFx4EnuZCXhqoaE0yN3iK9KnCYBYGPHKc=";
