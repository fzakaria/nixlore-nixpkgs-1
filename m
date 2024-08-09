From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freerdp: add some key programs to passthru.tests
Date: Fri, 09 Aug 2024 14:30:44 +0000
Message-ID: <333469.patch.9b83914b1a6e@nixpkgs.nixlore.dev>
In-Reply-To: <333469@nixpkgs.nixlore.dev>
References: <333469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333469/commits/9b83914b1a6ecf8a2612f88b21d8f5cd7f191198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/3.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
index 29f79e31067b..7cab558eff14 100644
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ b/pkgs/applications/networking/remote/freerdp/3.nix
@@ -61,6 +61,8 @@
 , withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
 
 , buildPackages
+, gnome
+, remmina
 }:
 
 let
@@ -194,6 +196,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-framework AudioToolbox"
   ]);
 
+  passthru.tests = {
+    inherit remmina;
+    inherit (gnome) gnome-remote-desktop;
+  };
+
   meta = with lib; {
     description = "Remote Desktop Protocol Client";
     longDescription = ''
