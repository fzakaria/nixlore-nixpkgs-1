From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] matomo: make src overridable
Date: Mon, 03 Feb 2025 11:39:16 +0000
Message-ID: <379079.patch.6ebb23e90d85@nixpkgs.nixlore.dev>
In-Reply-To: <379079@nixpkgs.nixlore.dev>
References: <379079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379079/commits/6ebb23e90d855b22dd12f0d45e93cd2b27adc808
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 6 ++++--
 pkgs/top-level/all-packages.nix    | 8 +++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index d3753c2b954a..a052275774ed 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -6,12 +6,14 @@
   php,
   nixosTests,
 }:
-
+let
+  fetchurl' = lib.makeOverridable fetchurl;
+in
 stdenv.mkDerivation (finalAttrs: {
   name = "matomo";
   version = "5.2.2";
 
-  src = fetchurl {
+  src = fetchurl' {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a7bc46e3b71..6dcd1160f7e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12278,14 +12278,12 @@ with pkgs;
       # Matomo 4.x.
       matomo_5 = callPackage ../by-name/ma/matomo/package.nix { };
       # Matomo 4 reached EOL and will be replaced by matomo_5 in NixOS 25.05
-      matomo = matomo_5.overrideAttrs rec {
+      matomo = matomo_5.overrideAttrs (old: {
         version = "4.16.1";
-        # fetchurl does not support `.override`
-        src = fetchurl {
-          url = "https://builds.matomo.org/matomo-${version}.tar.gz";
+        src = old.src.override {
           hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
         };
-      };
+      });
     })
     matomo_5
     matomo;
