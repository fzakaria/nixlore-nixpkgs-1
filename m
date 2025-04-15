From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dune_3: drop deprecated apple_sdk
Date: Tue, 15 Apr 2025 22:36:18 +0000
Message-ID: <399008.patch.13747a2f267b@nixpkgs.nixlore.dev>
In-Reply-To: <399008@nixpkgs.nixlore.dev>
References: <399008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399008/commits/13747a2f267b568d02e5f38fc73bb788e5aecd1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune/3.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 8e518ec9c258..6bf02decd1b1 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -4,7 +4,6 @@
   fetchurl,
   ocaml,
   findlib,
-  darwin,
   ocaml-lsp,
   dune-release,
 }:
@@ -27,10 +26,6 @@ else
       findlib
     ];
 
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.CoreServices
-    ];
-
     strictDeps = true;
 
     buildFlags = [ "release" ];
