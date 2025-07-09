From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] use wrapGAppsHook
Date: Wed, 09 Jul 2025 10:40:00 +0000
Message-ID: <423745.patch.310ebe33aa35@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/310ebe33aa35654d7ac534e8c1a08f8dc614df02
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/omenrgb.nix  | 14 ++++----------
 pkgs/by-name/om/omenrgb/package.nix |  5 +++++
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/omenrgb.nix b/nixos/modules/hardware/omenrgb.nix
index 94244d4ce1a8..d723bbc66787 100644
--- a/nixos/modules/hardware/omenrgb.nix
+++ b/nixos/modules/hardware/omenrgb.nix
@@ -22,17 +22,11 @@ in
 
     services.udev.packages = [ cfg.package ];
 
-    environment = {
-      systemPackages = [
-        cfg.package
-        pkgs.gtk3
-      ];
+    environment.systemPackages = [
+      cfg.package
+      pkgs.gtk3
+    ];
 
-      variables = {
-        GSETTINGS_SCHEMA_DIR = "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";
-      };
-
-    };
   };
 
   meta.maintainers = pkgs.omenrgb.meta.maintainers;
diff --git a/pkgs/by-name/om/omenrgb/package.nix b/pkgs/by-name/om/omenrgb/package.nix
index 3e5f70053dc3..a2975a8f7dc6 100644
--- a/pkgs/by-name/om/omenrgb/package.nix
+++ b/pkgs/by-name/om/omenrgb/package.nix
@@ -5,6 +5,7 @@
   gcc,
   wxGTK32,
   coreutils,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation {
@@ -23,6 +24,10 @@ stdenv.mkDerivation {
       --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'
   '';
 
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
   buildInputs = [
     gcc
     wxGTK32
