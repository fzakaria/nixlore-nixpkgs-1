From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-settings-daemon: substitute the GTK3 theme path
Date: Thu, 10 Apr 2025 14:26:54 +0000
Message-ID: <397690.patch.3a433b61b724@nixpkgs.nixlore.dev>
In-Reply-To: <397690@nixpkgs.nixlore.dev>
References: <397690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397690/commits/3a433b61b724c412225004b1d4f6b6aa744a6465
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory `/usr/share/themes/adw-gtk3*` is not accessible on NixOS
because the directory `/usr` does not exist on NixOS. The package
`adw-gtk3` exists in nixpkgs that provides this exact GTK theme which
upstream uses. Substitute the FHS path with the path of the
`adw-gtk3` package from the Nix store.
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 3cdddb2bbc1b..1b0f3cebb46b 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   rustPlatform,
   pop-gtk-theme,
+  adw-gtk3,
   pkg-config,
   geoclue2-with-demo-agent,
   libinput,
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace src/battery.rs \
       --replace-fail '/usr/share/sounds/Pop/' '${pop-gtk-theme}/share/sounds/Pop/'
+    substituteInPlace src/theme.rs \
+      --replace-fail '/usr/share/themes/adw-gtk3' '${adw-gtk3}/share/themes/adw-gtk3'
   '';
 
   useFetchCargoVendor = true;
