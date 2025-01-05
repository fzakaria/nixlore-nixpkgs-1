From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] haskellPackages.gi_g*k_4: remove machinery
Date: Sun, 05 Jan 2025 17:20:18 +0000
Message-ID: <371195.patch.0f59581450ba@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/0f59581450ba6d38660a319fe6692ab4b04231db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream has decided that gi-g*k == 4.* should be replaced by dedicated
  gi-g*k4 packages. The latest versions of gi-adwaita and gi-gsk use these
  already.

- gi-gtk == 4.0.12 and gi-gdk == 4.0.10 are compat packages
  forwarding (?) to the corresponding gi-g*k4 package. The gi_g*k_4
  alias is retained for now, but should be removed eventually.

WARNING: Builds are totally untested. Especiall gi-g*k may not work
correctly.
---
 .../haskell-modules/configuration-common.nix    | 17 +++--------------
 .../haskell-modules/configuration-nix.nix       |  4 ++--
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 25dc830455a9..5b28b2ab0d6a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2218,20 +2218,9 @@ self: super: {
   }) super.gi-gtk-declarative;
   gi-gtk-declarative-app-simple = doJailbreak super.gi-gtk-declarative-app-simple;
 
-  gi-gtk_4 = self.gi-gtk_4_0_11;
-  gi-gtk_4_0_11 = doDistribute (super.gi-gtk_4_0_11.override {
-    gi-gdk = self.gi-gdk_4;
-  });
-  gi-gdk_4 = self.gi-gdk_4_0_9;
-  gi-gdk_4_0_9 = doDistribute super.gi-gdk_4_0_9;
-  # GSK is only used for GTK 4.
-  gi-gsk = super.gi-gsk.override {
-    gi-gdk = self.gi-gdk_4;
-  };
-  gi-adwaita = super.gi-adwaita.override {
-    gi-gdk = self.gi-gdk_4;
-    gi-gtk = self.gi-gtk_4;
-  };
+  # FIXME: These should be removed as gi-gtk4/gi-gdk4 become the standard
+  gi-gtk_4 = self.gi-gtk_4_0_12;
+  gi-gdk_4 = self.gi-gdk_4_0_10;
 
   # 2023-04-09: haskell-ci needs Cabal-syntax 3.10
   # 2024-03-21: pins specific version of ShellCheck
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 14418de2ede9..c2b0360d83dc 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1429,8 +1429,8 @@ self: super: builtins.intersectAttrs super {
     }) super)
       gi-javascriptcore
       gi-webkit2webextension
-      gi-gtk_4_0_11
-      gi-gdk_4_0_9
+      gi-gtk_4_0_12
+      gi-gdk_4_0_10
       gi-gsk
       gi-adwaita
       sdl2-ttf
