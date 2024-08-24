From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests/ayatana-indicators: Add ayatana-indicators-bluetooth
Date: Sat, 24 Aug 2024 09:21:59 +0000
Message-ID: <336982.patch.00929036f88e@nixpkgs.nixlore.dev>
In-Reply-To: <336982@nixpkgs.nixlore.dev>
References: <336982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336982/commits/00929036f88e1bb6642e3595f10656f341abe5f6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ayatana-indicators.nix                      | 1 +
 pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index 72d172d3885d..8d134e1af2ee 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -33,6 +33,7 @@ in
         packages =
           with pkgs;
           [
+            ayatana-indicator-bluetooth
             ayatana-indicator-datetime
             ayatana-indicator-display
             ayatana-indicator-messages
diff --git a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
index 59039f4f47e6..7f4eb6cef35a 100644
--- a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   gitUpdater,
+  nixosTests,
   cmake,
   gettext,
   glib,
@@ -65,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     updateScript = gitUpdater { };
+    tests.vm = nixosTests.ayatana-indicators;
   };
 
   meta = {
