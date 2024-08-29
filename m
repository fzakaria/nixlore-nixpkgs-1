From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revolver: fix update script
Date: Thu, 29 Aug 2024 23:47:25 +0000
Message-ID: <338279.patch.acb872c48201@nixpkgs.nixlore.dev>
In-Reply-To: <338279@nixpkgs.nixlore.dev>
References: <338279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338279/commits/acb872c482015a499d8a30e9db2ffadc4c3c69c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revolver/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
index 37eac352fd82..fd6c63266b38 100644
--- a/pkgs/by-name/re/revolver/package.nix
+++ b/pkgs/by-name/re/revolver/package.nix
@@ -5,7 +5,7 @@
   zsh,
   installShellFiles,
   ncurses,
-  nix-update-script,
+  unstableGitUpdater,
   testers,
   runCommand,
 }:
@@ -79,7 +79,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         version = "0.2.0";
       };
     };
-    updateScript = nix-update-script { };
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
   };
 
   meta = {
