From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Thu, 22 May 2025 13:54:58 +0000
Message-ID: <409773.patch.26506af38594@nixpkgs.nixlore.dev>
In-Reply-To: <409773@nixpkgs.nixlore.dev>
References: <409773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409773/commits/26506af385942cb6d96c1c5aaf8498145f81cb8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aac2e41ce04c2dfab59497a741d34ab6994e9512)
---
 nixos/modules/services/search/meilisearch.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 03b581c4d8cd..0194a658c0d3 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -129,6 +129,22 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    warnings = lib.optional (lib.versionOlder cfg.package.version "1.12") ''
+      Meilisearch 1.11 will be removed in NixOS 25.11. As it was the last
+      version not to support dumpless upgrades, you will have to manually
+      migrate your data before that. Instructions can be found at
+      https://www.meilisearch.com/docs/learn/update_and_migration/updating#using-a-dump
+      and afterwards, you can set `services.meilisearch.package = pkgs.meilisearch;`
+      to use the latest version.
+    '';
+
+    services.meilisearch.package = lib.mkDefault (
+      if lib.versionAtLeast config.system.stateVersion "25.05" then
+        pkgs.meilisearch
+      else
+        pkgs.meilisearch_1_11
+    );
+
     # used to restore dumps
     environment.systemPackages = [ cfg.package ];
 
