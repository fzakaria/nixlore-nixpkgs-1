From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy27Packages.ray.optional-dependencies: fix the eval
Date: Tue, 23 Jul 2024 20:44:41 +0000
Message-ID: <329505.patch.1ba8bcf8aee8@nixpkgs.nixlore.dev>
In-Reply-To: <329505@nixpkgs.nixlore.dev>
References: <329505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329505/commits/1ba8bcf8aee8be8aea26b2e6728e68a274790548
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. pypy27Packages.kserve.dependencies
    error:
       … while evaluating the attribute 'passthru.optional-dependencies.serve-deps'
         at pkgs/stdenv/generic/make-derivation.nix:633:14:
          632|
          633|      inherit passthru overrideAttrs;
             |              ^
          634|      inherit meta;

       error: attribute 'optional-dependencies' missing
       at pkgs/development/python-modules/kserve/default.nix:77:8:
           76|     uvicorn
           77|   ] ++ ray.passthru.optional-dependencies.serve-deps;
             |        ^
           78|
---
 pkgs/development/python-modules/ray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 3b6976d02f72..69fbb8cae968 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -76,7 +76,7 @@ buildPythonPackage rec {
       // binary-hash
     );
 
-  optional-dependencies = rec {
+  passthru.optional-dependencies = rec {
     data-deps = [
       pandas
       pyarrow
