From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] matomo-beta: alias to matomo_5
Date: Mon, 03 Feb 2025 11:39:13 +0000
Message-ID: <379079.patch.b7b116a63938@nixpkgs.nixlore.dev>
In-Reply-To: <379079@nixpkgs.nixlore.dev>
References: <379079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379079/commits/b7b116a6393877a35744c7f81c2bafcfabaaf984
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matomo.nix                   | 9 ---------
 pkgs/servers/web-apps/matomo/default.nix | 7 -------
 pkgs/top-level/aliases.nix               | 1 +
 pkgs/top-level/all-packages.nix          | 3 +--
 4 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index e944229dede8..7592f4e2f43a 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -69,15 +69,6 @@ in
       boozedog
     ];
   };
-  matomo-beta = matomoTest pkgs.matomo-beta // {
-    name = "matomo-beta";
-    meta.maintainers = with maintainers; [
-      florianjacob
-      mmilata
-      twey
-      boozedog
-    ];
-  };
   matomo_5 = matomoTest pkgs.matomo_5 // {
     name = "matomo-5";
     meta.maintainers =
diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index d0c644dc8e0b..cac3daba93bb 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -17,13 +17,6 @@ let
       version = "5.2.2";
       hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
     };
-    matomo-beta = {
-      version = "5.2.2";
-      # `beta` examples: "b1", "rc1", null
-      # when updating: use null if stable version is >= latest beta or release candidate
-      beta = null;
-      hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
-    };
   };
   common =
     pname:
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ec2297bb4843..4e8eb2d737a1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -768,6 +768,7 @@ mapAliases {
   mathematica9 = throw "mathematica9 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
   mathematica10 = throw "mathematica10 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
   mathematica11 = throw "mathematica11 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
+  matomo-beta = lib.warn "matomo-beta will be removed in NixOS 25.05" matomo_5; # Added 2025-02-03
   matrique = throw "'matrique' has been renamed to/replaced by 'spectral'"; # Converted to throw 2024-10-17
   matrix-sliding-sync = throw "matrix-sliding-sync has been removed as matrix-synapse 114.0 and later covers its functionality"; # Added 2024-10-20
   maui-nota = libsForQt5.mauiPackages.nota; # added 2022-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 195ad84ee6d9..530586c72f05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12270,8 +12270,7 @@ with pkgs;
   tt-rss = callPackage ../servers/tt-rss { };
   inherit (callPackages ../servers/web-apps/matomo {})
     matomo
-    matomo_5
-    matomo-beta;
+    matomo_5;
 
   inherit (callPackages ../servers/unifi { })
     unifi8;
