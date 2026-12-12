From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dunst: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:59:12 +0000
Message-ID: <601294.patch.8905a24629dc@nixpkgs.nixlore.dev>
In-Reply-To: <601294@nixpkgs.nixlore.dev>
References: <601294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601294/commits/8905a24629dc9a3e79a98634abcc98e5af86b1db
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dunst/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index 6bb409fbec2f..2825841f6757 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   pkg-config,
   which,
@@ -40,15 +41,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Idh/moq+OjD3VpZKJ3blO1JAK7PPX42z15rQz/JZb84=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     pkg-config
     which
-    systemdLibs
     makeWrapper
+    gdk-pixbuf # Setup hook for GDK_PIXBUF_MODULE_FILE
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of dunstctl
+    systemdLibs # systemd.pc enables the user service
     cairo
     dbus
     gdk-pixbuf
@@ -76,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "PREFIX=$(out)"
-    "VERSION=$(version)"
+    "VERSION=${finalAttrs.version}"
     "SYSCONFDIR=/etc/xdg"
     "SYSCONF_FORCE_NEW=0"
     "SERVICEDIR_DBUS=$(out)/share/dbus-1/services"
