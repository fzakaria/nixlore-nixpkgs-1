From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] third attempt at proper manual building, if manual took less time to build on my machine than on CI it'd be so great
Date: Wed, 26 Feb 2025 01:38:11 +0000
Message-ID: <385143.patch.e5d35eff4b61@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/e5d35eff4b61b644e415eb2fdeb8136f10d316de
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c81968190c0a..a74725468724 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -281,10 +281,10 @@ in
           If they build fine then they will be upgraded, if not they will be left at their
           current setting.
 
-          Using [`maxDesyncAge`](#opt-system.autoUpgrade.desync.maxDesyncAge), you can
+          Using [`maxDesyncAge`](#opt-system.autoUpgrade.desync._name_.maxDesyncAge), you can
           limit the number of rebuilds that one nixpkgs version is allowed to span.
           For example, if you have [`system.autoUpgrade`](#opt-system.autoUpgrade) set to
-          upgrade once a day, and [`maxDesyncAge`](#opt-system.autoUpgrade.desync.maxDesyncAge)
+          upgrade once a day, and [`maxDesyncAge`](#opt-system.autoUpgrade.desync._name_.maxDesyncAge)
           set to `14` (the default), then your packages will always be on a version of `nixpkgs`
           that is at most two weeks old.
           If no such version has a passing build for two weeks, then the `mixos-rebuild`
@@ -293,7 +293,7 @@ in
           Finally, note that overlays are not taken into account inside desyncs. This is
           because, otherwise, evaluation would enter infinite loops.
           If you need to overlay your desyncs, you can use the
-          [`desync.*.overlays`](#opt-system.autoUpgrade.desync.overlays) option.
+          [`desync.*.overlays`](#opt-system.autoUpgrade.desync._name_.overlays) option.
 
           For example, you can use this module this way, in order to get your system to
           auto-upgrade even if `matrix-synapse` does not build on the latest channel:
@@ -408,7 +408,7 @@ in
                 readOnly = true;
                 description = ''
                   The path to the last known-working version of nixpkgs that passes all
-                  [`requireBuilds`](#opt-system.autoUpgrade.desync.requireBuilds).
+                  [`requireBuilds`](#opt-system.autoUpgrade.desync._name_.requireBuilds).
 
                   This option is read-only, and is the result of this package.
                 '';
@@ -419,7 +419,7 @@ in
                 readOnly = true;
                 description = ''
                   The last known-working version of nixpkgs that passes all
-                  [`requireBuilds`](#opt-system.autoUpgrade.desync.requireBuilds).
+                  [`requireBuilds`](#opt-system.autoUpgrade.desync._name_.requireBuilds).
 
                   This option is read-only, and is the result of this package.
                 '';
