From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/systems: use lib.systems.parse and lib.systems.inspect.predicates instead of re-importing
Date: Tue, 12 Mar 2024 17:35:47 +0000
Message-ID: <295374.patch.123a2f0fcc96@nixpkgs.nixlore.dev>
In-Reply-To: <295374@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374/commits/123a2f0fcc96cc7828ef942a88d3608b55d6d81c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 2 +-
 lib/systems/parse.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index c6a33781ae28..3ce1db2b8987 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -1,5 +1,5 @@
 { lib }:
-with import ./parse.nix { inherit lib; };
+with lib.systems.parse;
 with lib.attrsets;
 with lib.lists;
 
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b69ad669e187..7161b30dc571 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -19,7 +19,7 @@ with lib.lists;
 with lib.types;
 with lib.attrsets;
 with lib.strings;
-with (import ./inspect.nix { inherit lib; }).predicates;
+with lib.systems.inspect.predicates;
 
 let
   inherit (lib.options) mergeOneOption;
