From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile: restore "qtile" and deprecate "qtile-unwrapped"
Date: Tue, 05 Nov 2024 20:35:48 +0000
Message-ID: <353906.patch.8ba500e53522@nixpkgs.nixlore.dev>
In-Reply-To: <353906@nixpkgs.nixlore.dev>
References: <353906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353906/commits/8ba500e53522e991c34308796297997d9ed4477f
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes and completes #316239
---
 nixos/modules/services/x11/window-managers/qtile.nix | 2 +-
 pkgs/top-level/aliases.nix                           | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 4603ca3fb50f..9b27bb87bbc2 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -14,7 +14,7 @@ in
   options.services.xserver.windowManager.qtile = {
     enable = mkEnableOption "qtile";
 
-    package = mkPackageOption pkgs "qtile-unwrapped" { };
+    package = mkPackageOption pkgs "qtile" { };
 
     configFile = mkOption {
       type = with types; nullOr path;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3eb9296dc85c..bd971b4fbfcd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1024,7 +1024,8 @@ mapAliases {
   qt5ct = throw "'qt5ct' has been renamed to/replaced by 'libsForQt5.qt5ct'"; # Converted to throw 2024-10-17
   qt6ct = qt6Packages.qt6ct; # Added 2023-03-07
   qtcurve = throw "'qtcurve' has been renamed to/replaced by 'libsForQt5.qtcurve'"; # Converted to throw 2024-10-17
-  qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12
+  qtile = python3Packages.qtile; # Added 2024-11-05
+  qtile-unwrapped = throw "'qtile-unwrapped' has been removed, as Qtile now wraps extra packages by itself. Please, use 'qtile' instead"; # Converted to throw 2024-11-05
   quantum-espresso-mpi = quantum-espresso; # Added 2023-11-23
   quicklispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesABCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
