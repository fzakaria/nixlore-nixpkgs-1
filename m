From: "John Whitman" <john@s2sq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Relocates release note to derivation comment.
Date: Thu, 04 Jul 2024 15:30:25 +0000
Message-ID: <324591.patch.a4afd7b04558@nixpkgs.nixlore.dev>
In-Reply-To: <324591@nixpkgs.nixlore.dev>
References: <324591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324591/commits/a4afd7b04558b40c0f90f32ecc1a3ddb8c9e8215
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md  | 4 ----
 pkgs/applications/office/ib/controller/default.nix | 2 +-
 pkgs/applications/office/ib/tws/default.nix        | 2 +-
 3 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 905b33c348f2..f8730cfc29d6 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -99,10 +99,6 @@
   before changing the package to `pkgs.stalwart-mail` in
   [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
 
-- Legacy package `ib-tws` can no longer connect to Interactive Brokers, so has
-  been marked as broken (ref [#40784](https://github.com/NixOS/nixpkgs/issues/40784)).
-  The accompanying `ib-controller` has also been marked broken.
-
 - `androidndkPkgs` has been updated to `androidndkPkgs_26`.
 
 - Android NDK version 26 and SDK version 33 are now the default versions used for cross compilation to android.
diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
index 93a6201b490c..c0f49a516311 100644
--- a/pkgs/applications/office/ib/controller/default.nix
+++ b/pkgs/applications/office/ib/controller/default.nix
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Automation Controller for the Trader Work Station of Interactive Brokers";
-    broken = true;
+    broken = true;  # Ref: https://github.com/NixOS/nixpkgs/issues/40784
     homepage = "https://github.com/ib-controller/ib-controller";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
diff --git a/pkgs/applications/office/ib/tws/default.nix b/pkgs/applications/office/ib/tws/default.nix
index 6beb68ad5e04..ff8e40199c96 100644
--- a/pkgs/applications/office/ib/tws/default.nix
+++ b/pkgs/applications/office/ib/tws/default.nix
@@ -85,8 +85,8 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
-    broken = true;
     description = "Trader Work Station of Interactive Brokers";
+    broken = true;  # Ref: https://github.com/NixOS/nixpkgs/issues/40784
     homepage = "https://www.interactivebrokers.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
