From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: add override emacs-noc
Date: Thu, 02 Jan 2025 19:12:18 +0000
Message-ID: <370335.patch.4f0ada906de2@nixpkgs.nixlore.dev>
In-Reply-To: <370335@nixpkgs.nixlore.dev>
References: <370335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370335/commits/4f0ada906de2e7246fc40378661de98d7e8227ba
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 2801a660f312..c151cf10dbbb 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -68,6 +68,10 @@ lib.makeScope pkgs.newScope (
       noGui = true;
     };
 
+    emacs30-noc = self.emacs30.override {
+      withNativeCompilation = false;
+    };
+
     emacs30-pgtk = self.emacs30.override {
       withPgtk = true;
     };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 490abbd856f8..16beba8283fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13478,6 +13478,7 @@ with pkgs;
     emacs30
     emacs30-gtk3
     emacs30-nox
+    emacs30-noc
     emacs30-pgtk
 
     emacs28-macport
@@ -13488,6 +13489,7 @@ with pkgs;
   emacs = emacs29;
   emacs-gtk = emacs29-gtk3;
   emacs-nox = emacs29-nox;
+  emacs-noc = emacs30-noc;
 
   emacsPackagesFor = emacs: import ./emacs-packages.nix {
     inherit (lib) makeScope makeOverridable dontRecurseIntoAttrs;
