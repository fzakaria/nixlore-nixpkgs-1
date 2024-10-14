From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] entangle: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:11 +0000
Message-ID: <348601.patch.9affc1b3d88f@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/9affc1b3d88f9f69f4b87e88c7103c20365bdb32
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/en/entangle/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index fd5f3873df78..dab4bd89fe73 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -120,11 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
       -e "/gtk-update-icon-cache/d"
   '';
 
-  postInstall = ''
-    substituteInPlace "$out/share/applications/org.entangle_photo.Manager.desktop" \
-      --replace "Exec=entangle" "Exec=$out/bin/entangle"
-  '';
-
   meta = {
     description = "Tethered camera control and capture";
     longDescription = ''
