From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-cd-base: add git & rsync
Date: Mon, 02 Dec 2024 03:20:47 +0000
Message-ID: <360958.patch.9a13d9974bce@nixpkgs.nixlore.dev>
In-Reply-To: <360958@nixpkgs.nixlore.dev>
References: <360958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360958/commits/9a13d9974bced19a624e8136805483a11cb78094
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9a119ead4272db6f3b9f44355251418abed8c60)
---
 nixos/modules/installer/cd-dvd/installation-cd-base.nix     | 6 ++++++
 .../installer/cd-dvd/installation-cd-graphical-base.nix     | 4 ----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
index d36c90c6254e..15304c995f10 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
@@ -42,5 +42,11 @@
     done
   '';
 
+  environment.defaultPackages = with pkgs; [
+    rsync
+  ];
+
+  programs.git.enable = lib.mkDefault true;
+
   system.stateVersion = lib.mkDefault lib.trivial.release;
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index f4a2884964f5..095f1f8fa860 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -49,10 +49,6 @@
     vim
     nano
 
-    # Include some version control tools.
-    git
-    rsync
-
     # Firefox for reading the manual.
     firefox
 
