From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-workspaces: use `makeBinaryWrapper`
Date: Mon, 09 Jun 2025 15:02:30 +0000
Message-ID: <415334.patch.0064ff0ea022@nixpkgs.nixlore.dev>
In-Reply-To: <415334@nixpkgs.nixlore.dev>
References: <415334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415334/commits/0064ff0ea022c5c8e3b42624b3e27b79cf89b6bf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-workspaces/workspacesclient.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
index 4c4d93b53cd1..97f1d473c832 100644
--- a/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
+++ b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   dpkg,
-  makeWrapper,
+  makeBinaryWrapper,
   glib-networking,
 }:
 
@@ -16,7 +16,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     urls = [
-      # Check new version at https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/Packages
       "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/workspacesclient_${finalAttrs.version}_amd64.deb"
     ];
     hash = "sha256-VPNZN9AsrGJ56O8B5jxlgLMvrUViTv6yto8c5pGQc0A=";
@@ -24,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     dpkg
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   installPhase = ''
