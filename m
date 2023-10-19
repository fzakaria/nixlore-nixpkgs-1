From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qt: improve module documentation
Date: Thu, 19 Oct 2023 12:18:46 +0000
Message-ID: <262051.patch.38623a80038f@nixpkgs.nixlore.dev>
In-Reply-To: <262051@nixpkgs.nixlore.dev>
References: <262051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262051/commits/38623a80038f638bd6da083e762e803b7616267c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index da2a7f876283..f82b7ab85a8c 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -41,7 +41,14 @@ in
 
   options = {
     qt = {
-      enable = lib.mkEnableOption (lib.mdDoc "Qt theming configuration");
+      enable = lib.mkEnableOption "" // {
+        description = lib.mdDoc ''
+          Whether to enable Qt configuration, including theming.
+
+          Enabling this option is necessary for Qt plugins to work in the
+          installed profiles (e.g.: `nix-env -i` or `environment.systemPackages`).
+        '';
+      };
 
       platformTheme = lib.mkOption {
         type = with lib.types; nullOr (enum (lib.attrNames platformPackages));
