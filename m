From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lug-helper: fix missing dependencies
Date: Tue, 17 Dec 2024 21:44:20 +0000
Message-ID: <366008.patch.ab27e24a78b4@nixpkgs.nixlore.dev>
In-Reply-To: <366008@nixpkgs.nixlore.dev>
References: <366008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366008/commits/ab27e24a78b47fafa4ea8f5db3d4d76526bab2eb
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Added missing dependencies for winetricks

* Added libnotify for notifications
---
 pkgs/by-name/lu/lug-helper/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
index 20726e8f7f9e..5514d18dd1e9 100644
--- a/pkgs/by-name/lu/lug-helper/package.nix
+++ b/pkgs/by-name/lu/lug-helper/package.nix
@@ -7,6 +7,9 @@
   coreutils,
   findutils,
   zenity,
+  unzip,
+  cabextract,
+  libnotify,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -55,6 +58,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           coreutils
           findutils
           zenity
+          cabextract
+          unzip
+          libnotify
         ]
       }
 
