From: "Aaron Honeycutt" <aaronhoneycutt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-term: 0-unstable-2024-04-15 -> 1.0.0-alpha.1
Date: Wed, 24 Jul 2024 18:02:53 +0000
Message-ID: <329710.patch.a5cbcc5f4f8d@nixpkgs.nixlore.dev>
In-Reply-To: <329710@nixpkgs.nixlore.dev>
References: <329710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329710/commits/a5cbcc5f4f8dc57c200279600aa596fe8ecda4c9
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index b2bcf3ebccbc..c5dcef0eedd1 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -19,11 +19,12 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cosmic-term";
-  version = "unstable-2024-04-14";
+  version = "1.0.0-alpha.1";
+
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
-    rev = "3e41d261a9d5d2284cd6ae85acde2562b8a5ccd6";
+    rev = "epoch-${version}";
     hash = "sha256-IVLwWG4WUGXK9jY/d0Vr8RX/Klj1mUe4Q7Huv0BkjDo=";
   };
 
@@ -48,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   # COSMIC applications now uses vergen for the About page
   # Update the COMMIT_DATE to match when the commit was made
-  env.VERGEN_GIT_COMMIT_DATE = "2024-04-14";
+  env.VERGEN_GIT_COMMIT_DATE = "2024-08-03";
   env.VERGEN_GIT_SHA = src.rev;
 
   postPatch = ''
