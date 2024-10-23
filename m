From: "m1dugh" <romain.le-miere@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] {gpauth, gpclient}: replace package by globalprotect-openconnect_2
Date: Wed, 23 Oct 2024 20:04:38 +0000
Message-ID: <350777.patch.3fb751cac774@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777/commits/3fb751cac7741321b6d63240da22f7bc00bdf422
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  8 +--
 pkgs/by-name/gp/gpauth/package.nix            | 50 ------------------
 pkgs/by-name/gp/gpclient/package.nix          | 52 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 4 files changed, 5 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/by-name/gp/gpauth/package.nix
 delete mode 100644 pkgs/by-name/gp/gpclient/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 000df6e978b4..02ab296c808b 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -693,10 +693,10 @@
 - `isync` has been updated to version `1.5.0`, which introduces some breaking changes. See the [compatibility concerns](https://sourceforge.net/projects/isync/files/isync/1.5.0/) for more details.
 
 - Legacy package `globalprotect-openconnect` 1.x and related module
-  `services.globalprotect` were dropped. Two new packages -- `gpauth` and `gpclient`
-  from the 2.x version of the GlobalProtect-openconnect project -- are added in its
-  place. The GUI components related to the project are non-free and not
-  packaged.
+  `services.globalprotect` were dropped. Two new packages -- `globalprotect-openconnect_2` and
+  `globalprotect-openconnect_2_withGui` resulting from the 2.x version of the GlobalProtect-openconnect project
+  -- are added in its place. The GUI version has an unfree license, and the regular version is under
+  `gpl3` license. See [homepage](https://github.com/yuezk/GlobalProtect-openconnect) for more info.
 
 - Compatible string matching for `hardware.deviceTree.overlays` has been changed to a more correct behavior. See [below](#sec-release-24.11-migration-dto-compatible) for details.
 
diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
deleted file mode 100644
index c54be41b2f06..000000000000
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  rustPlatform,
-  lib,
-  fetchFromGitHub,
-  libsoup,
-  openssl,
-  pkg-config,
-  perl,
-  webkitgtk_4_0,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gpauth";
-  version = "2.3.7";
-
-  src = fetchFromGitHub {
-    owner = "yuezk";
-    repo = "GlobalProtect-openconnect";
-    rev = "v${version}";
-    hash = "sha256-Zr888II65bUjrbStZfD0AYCXKY6VdKVJHQhbKwaY3is=";
-  };
-
-  buildAndTestSubdir = "apps/gpauth";
-  cargoHash = "sha256-AuYw8CC0bMJzIJJQXhcQajQ4SACz4aKv6rG4HMq7U18=";
-
-  nativeBuildInputs = [
-    perl
-    pkg-config
-  ];
-  buildInputs = [
-    libsoup
-    openssl
-    webkitgtk_4_0
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/changelog.md";
-    description = "A CLI for GlobalProtect VPN, based on OpenConnect, supports the SSO authentication method";
-    longDescription = ''
-      A CLI for GlobalProtect VPN, based on OpenConnect, supports the SSO
-      authentication method. Inspired by gp-saml-gui.
-
-      The CLI version is always free and open source in this repo. It has almost
-      the same features as the GUI version.
-    '';
-    homepage = "https://github.com/${src.owner}/${src.repo}";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ binary-eater ];
-  };
-}
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
deleted file mode 100644
index 49277a0a2462..000000000000
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  rustPlatform,
-  glib-networking,
-  gpauth,
-  makeWrapper,
-  openconnect,
-  openssl,
-  perl,
-  vpnc-scripts,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gpclient";
-
-  inherit (gpauth) version src meta;
-
-  buildAndTestSubdir = "apps/gpclient";
-  cargoHash = "sha256-aJYFBvVrj1n2+9WLLBH5WTRRzTle19LsdJ2DielJYik=";
-
-  nativeBuildInputs = [
-    perl
-    makeWrapper
-  ];
-  buildInputs = [
-    gpauth
-    openconnect
-    openssl
-    glib-networking
-  ];
-
-  preConfigure = ''
-    substituteInPlace crates/gpapi/src/lib.rs \
-      --replace-fail /usr/bin/gpauth ${gpauth}/bin/gpauth
-    substituteInPlace crates/common/src/vpn_utils.rs \
-      --replace-fail /usr/sbin/vpnc-script ${vpnc-scripts}/bin/vpnc-script
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/applications
-    cp packaging/files/usr/share/applications/gpgui.desktop $out/share/applications/gpgui.desktop
-  '';
-
-  preFixup = ''
-    wrapProgram "$out/bin/gpclient" \
-      --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/share/applications/gpgui.desktop \
-      --replace-fail /usr/bin/gpclient $out/bin/gpclient
-  '';
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cb5dacc505ca..a71dc3022bed 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -439,7 +439,7 @@ mapAliases {
   glew-egl = lib.warn "'glew-egl' is now provided by 'glew' directly" glew; # Added 2024-08-11
   glfw-wayland = glfw; # Added 2024-04-19
   glfw-wayland-minecraft = glfw3-minecraft; # Added 2024-05-08
-  globalprotect-openconnect = throw "'globalprotect-openconnect' has been renamed to/replaced by 'gpauth' and 'gpclient'"; # Added 2024-09-21
+  globalprotect-openconnect = throw "'globalprotect-openconnect' has been renamed to/replaced by 'globalprotect-openconnect_2'"; # Added 2024-11-12
   glxinfo = mesa-demos; # Added 2024-07-04
   gmailieer = throw "'gmailieer' has been renamed to/replaced by 'lieer'"; # Converted to throw 2024-10-17
   gnatboot11 = gnat-bootstrap11;
