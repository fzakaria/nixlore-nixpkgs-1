From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptyxis: 46.6 -> 47.2
Date: Wed, 16 Oct 2024 08:40:50 +0000
Message-ID: <348981.patch.f687a6f7d88f@nixpkgs.nixlore.dev>
In-Reply-To: <348981@nixpkgs.nixlore.dev>
References: <348981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348981/commits/f687a6f7d88ff42b50ad5e55fbfb1d93b297f633
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptyxis/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pt/ptyxis/package.nix b/pkgs/by-name/pt/ptyxis/package.nix
index 1fe983d258d6..9b3fbaf6e091 100644
--- a/pkgs/by-name/pt/ptyxis/package.nix
+++ b/pkgs/by-name/pt/ptyxis/package.nix
@@ -16,24 +16,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ptyxis";
-  version = "46.6";
+  version = "47.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "chergert";
     repo = "ptyxis";
     rev = finalAttrs.version;
-    hash = "sha256-exsb5+5jxUKRHDaaBG3rJcJoqLGa6n/dsMlDtwUGfJo=";
+    hash = "sha256-8b+leFzVEj75xAnGwmVoCr6+mTO3e+DOPUNe0A5KGYY=";
   };
 
-  # FIXME: drop patched vte-gtk4 in 47.x release
-  vte-gtk4-patched = vte-gtk4.overrideAttrs (prev: {
-    patches = (prev.patches or [ ]) ++ [
-      "${finalAttrs.src}/build-aux/0001-a11y-implement-GtkAccessibleText.patch"
-      "${finalAttrs.src}/build-aux/0001-add-notification-and-shell-precmd-preexec.patch"
-    ];
-  });
-
   nativeBuildInputs = [
     meson
     ninja
@@ -45,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
     json-glib
-    finalAttrs.vte-gtk4-patched
+    vte-gtk4
     libportal-gtk4
     pcre2
   ];
