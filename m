From: "John Whitman" <john@s2sq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Marks ib-tws broken.
Date: Thu, 04 Jul 2024 15:30:23 +0000
Message-ID: <324591.patch.6684f579a798@nixpkgs.nixlore.dev>
In-Reply-To: <324591@nixpkgs.nixlore.dev>
References: <324591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324591/commits/6684f579a798c7ebc298c1e1f8f59a51f78dfcc9
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 pkgs/applications/office/ib/tws/default.nix       | 1 +
 2 files changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index f8730cfc29d6..51b816d90183 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -99,6 +99,9 @@
   before changing the package to `pkgs.stalwart-mail` in
   [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
 
+- Legacy package `ib-tws` can no longer connect to Interactive Brokers, so has
+  been marked as broken (ref [#40784](https://github.com/NixOS/nixpkgs/issues/40784)).
+
 - `androidndkPkgs` has been updated to `androidndkPkgs_26`.
 
 - Android NDK version 26 and SDK version 33 are now the default versions used for cross compilation to android.
diff --git a/pkgs/applications/office/ib/tws/default.nix b/pkgs/applications/office/ib/tws/default.nix
index 3b267d79f39f..6beb68ad5e04 100644
--- a/pkgs/applications/office/ib/tws/default.nix
+++ b/pkgs/applications/office/ib/tws/default.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
+    broken = true;
     description = "Trader Work Station of Interactive Brokers";
     homepage = "https://www.interactivebrokers.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
