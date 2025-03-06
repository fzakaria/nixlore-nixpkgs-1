From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freerdp3: fix passthru tests
Date: Thu, 06 Mar 2025 13:45:30 +0000
Message-ID: <387596.patch.e250ce830953@nixpkgs.nixlore.dev>
In-Reply-To: <387596@nixpkgs.nixlore.dev>
References: <387596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387596/commits/e250ce83095392ad398387e6fd05bd56e2e5c61b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
index beaa5b5d2149..9072f8549721 100644
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ b/pkgs/applications/networking/remote/freerdp/3.nix
@@ -61,7 +61,7 @@
   # tries to compile and run generate_argument_docbook.c
   withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 
-  gnome,
+  gnome-remote-desktop,
   remmina,
 }:
 
@@ -213,7 +213,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit remmina;
-    inherit (gnome) gnome-remote-desktop;
+    inherit gnome-remote-desktop;
   };
 
   meta = with lib; {
