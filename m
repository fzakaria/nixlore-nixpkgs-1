From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] deepin.dtk: add aliases
Date: Fri, 15 Mar 2024 08:30:34 +0000
Message-ID: <296102.patch.48e4be5aa937@nixpkgs.nixlore.dev>
In-Reply-To: <296102@nixpkgs.nixlore.dev>
References: <296102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296102/commits/48e4be5aa93781f34500ab2b8b450fef3012256f
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index e281cf249d50..6edbee4466a6 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -88,6 +88,12 @@ let
   } // lib.optionalAttrs config.allowAliases {
     dde-kwin = throw "The 'deepin.dde-kwin' package was removed as it is outdated and no longer relevant."; # added 2023-09-27
     dde-launcher = throw "The 'deepin.dde-launcher' is no longer maintained. Please use 'deepin.dde-launchpad' instead."; # added 2023-11-23
+    inherit (libsForQt5)
+      dtkcommon
+      dtkcore
+      dtkwidget
+      dtkdeclarative
+      ;
   };
 in
 lib.makeScope libsForQt5.newScope packages
