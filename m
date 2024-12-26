From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ex_doc: pin to elixir 1.17
Date: Thu, 26 Dec 2024 14:58:10 +0000
Message-ID: <368356.patch.431238adcc6e@nixpkgs.nixlore.dev>
In-Reply-To: <368356@nixpkgs.nixlore.dev>
References: <368356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368356/commits/431238adcc6e6ef70cc15413f2a9186659e1a4ed
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index fb12ebd58154..8bbd6418c4c2 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -73,7 +73,10 @@ let
       # Remove old versions of elixir, when the supports fades out:
       # https://hexdocs.pm/elixir/compatibility-and-deprecations.html
 
-      ex_doc = callPackage ./ex_doc { inherit elixir fetchMixDeps mixRelease; };
+      ex_doc = callPackage ./ex_doc {
+        inherit fetchMixDeps mixRelease;
+        elixir = elixir_1_17;
+      };
 
       elixir-ls = callPackage ./elixir-ls { inherit elixir fetchMixDeps mixRelease; };
 
