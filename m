From: "Riccardo Sacchetto" <rsacchetto@nexxontech.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immersed: add libraries to support Intel hardware encoding
Date: Fri, 18 Apr 2025 15:09:55 +0000
Message-ID: <399766.patch.2db0455735ed@nixpkgs.nixlore.dev>
In-Reply-To: <399766@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766/commits/2db0455735ed2f181ae83d551dbc6ac090b209cb
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/linux.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index dda4ed55adae..2a0b4a644e12 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -25,6 +25,13 @@ appimageTools.wrapAppImage {
 
   extraPkgs =
     pkgs: with pkgs; [
+      libva
+      # VAAPI backends
+      intel-media-driver
+      intel-vaapi-driver
+      nvidia-vaapi-driver
+      mesa
+      # Other dependencies
       libgpg-error
       fontconfig
       libGL
