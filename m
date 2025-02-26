From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] review comments
Date: Wed, 26 Feb 2025 01:38:00 +0000
Message-ID: <385143.patch.d92a2231ef86@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/d92a2231ef86611e20526ebd564d05e39e766887
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-types.section.md | 3 ++-
 nixos/doc/manual/release-notes/rl-2505.section.md    | 2 +-
 nixos/modules/tasks/auto-upgrade.nix                 | 8 ++++++++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 86389b215326..26b7ec775fd3 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -141,7 +141,8 @@ merging is handled.
 
 `types.extensionFunction`
 
-:   A type for an extension function (ie. overlay) to the Nixpkgs package set.
+:   An extension function (e.g. `final: prev: { }`). Typically used to overlay
+    the Nixpkgs package set or other "extensible" attrsets.
 
 ### Numeric types {#sec-option-types-numeric}
 
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 80403ba54b2a..ab7bd86523fa 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- The concept of desync was added to the `autoUpgrade` module. This allows people who use channels to update their system even if some of their packages do not build with the latest channel version. This works especially nicely with declarative containers. See [`system.autoUpgrade.desync`](options.html#opt-system.autoUpgrade.desync) for more details.
+- A `desync` option has been added to the `system.autoUpgrade` module, which allows upgrading the system's channels even when not all installed packages can be built. This works by continuing to track the problematic channel's previous revision, which is used for packages that are broken on the newer revision. Having multiple revisions of a channel can potentially lead to other issues, however many of these can be avoided by using declarative containers. See [`system.autoUpgrade.desync`](options.html#opt-system.autoUpgrade.desync) for more details.
 
 - Initial support for the [COSMIC DE](https://system76.com/cosmic), a Rust-based desktop environment by System76, makers of Pop!_OS. Toggle the greeter (login manager) using `services.displayManager.cosmic-greeter.enable` and the DE itself with `services.desktopManager.cosmic.enable`. Mostly stable but still experimental. Please report any issues to the [COSMIC DE tracker in Nixpkgs](https://github.com/NixOS/nixpkgs/issues/259641) instead of upstream.
 
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index e2cff9d7ea79..4a93bf048b42 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -279,6 +279,8 @@ in
           because, otherwise, evaluation would enter infinite loops.
           If you need to overlay your desyncs, you can use the `desync.*.overlays` option.
 
+          ::: {.example}
+
           For example, you can use this module this way, in order to get your system to
           auto-upgrade even if `matrix-synapse` does not build on the latest channel:
           ```nix
@@ -299,11 +301,17 @@ in
           }
           ```
 
+          :::
+
+          ::: {.warning}
+
           Note that you should be careful about where you use the desync: by using it you no
           longer have a single nixpkgs evaluation, and mix-and-matching packages could lead
           to unexpected results.
           Most of the time, you should likely use one full container for each desync, this
           way each nixos evaluation will be with a consistent set of packages.
+
+          :::
         '';
 
         type = lib.types.attrsOf (
