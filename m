From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcs: 5.28.1 -> 5.36.1
Date: Tue, 08 Jul 2025 12:35:26 +0000
Message-ID: <423463.patch.5f051bc0ab7d@nixpkgs.nixlore.dev>
In-Reply-To: <423463@nixpkgs.nixlore.dev>
References: <423463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423463/commits/5f051bc0ab7dfb0c98abd223eebd4dccec51a8b8
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added an update script.
---
 pkgs/by-name/gc/gcs/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 96bfbab97fc0..474dbda93855 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   buildNpmPackage,
+  nix-update-script,
   fetchFromGitHub,
   cacert,
   unzip,
@@ -21,8 +22,9 @@
 
 buildGoModule rec {
   pname = "gcs";
-  version = "5.28.1";
+  version = "5.36.1";
 
+  passthru.updateScript = nix-update-script { };
   src = fetchFromGitHub {
     owner = "richardwilkes";
     repo = "gcs";
