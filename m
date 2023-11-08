From: "outfoxxed" <outfoxxed@outfoxxed.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: add comment mentioning fixed issue
Date: Wed, 08 Nov 2023 08:16:30 +0000
Message-ID: <266215.patch.ffd18949654a@nixpkgs.nixlore.dev>
In-Reply-To: <266215@nixpkgs.nixlore.dev>
References: <266215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266215/commits/ffd18949654a8ccdbf485d7af6afd08d3c12af9b
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/rebar3-release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index d7b5057c4849..621887d6cd12 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -84,6 +84,7 @@ let
         runHook postInstall
       '';
 
+      # Release will generate a binary which will cause a read null byte failure, see #261354
       postInstall = lib.optionalString (releaseType == "escript") ''
         for dir in $out/rel/*/erts-*; do
           echo "ERTS found in $dir - removing references to erlang to reduce closure size"
