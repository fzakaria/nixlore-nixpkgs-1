From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frog-protocols: fix update script
Date: Tue, 24 Dec 2024 07:01:57 +0000
Message-ID: <367833.patch.4f0c9ec59409@nixpkgs.nixlore.dev>
In-Reply-To: <367833@nixpkgs.nixlore.dev>
References: <367833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367833/commits/4f0c9ec59409151cabe3507a6454a41cd96646b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frog-protocols/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
index 0219d0461ff5..908475a3c895 100644
--- a/pkgs/by-name/fr/frog-protocols/package.nix
+++ b/pkgs/by-name/fr/frog-protocols/package.nix
@@ -3,7 +3,7 @@
   lib,
   meson,
   ninja,
-  nix-update-script,
+  unstableGitUpdater,
   stdenv,
   testers,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = unstableGitUpdater { };
     tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
   };
 
