From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/emacs: only link `/share/emacs` if emacs is enabeld
Date: Fri, 14 Jun 2024 21:15:28 +0000
Message-ID: <319910.patch.79cac8470a6c@nixpkgs.nixlore.dev>
In-Reply-To: <319910@nixpkgs.nixlore.dev>
References: <319910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319910/commits/79cac8470a6cf9348469c22a5b36298b2874a464
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix     | 1 -
 nixos/modules/services/editors/emacs.nix | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index cf98e872e6bf..a12db529fcdd 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -151,7 +151,6 @@ in
         "/etc/gtk-3.0"
         "/lib" # FIXME: remove and update debug-info.nix
         "/sbin"
-        "/share/emacs"
         "/share/hunspell"
         "/share/org"
         "/share/themes"
diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 98d8506e6727..8008517de1e6 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -85,6 +85,8 @@ in
     environment.systemPackages = [ cfg.package editorScript ];
 
     environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
+
+    environment.pathsToLink = [ "/share/emacs" ];
   };
 
   meta.doc = ./emacs.md;
