From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] add maintainer and update script
Date: Sat, 14 Jun 2025 02:01:24 +0000
Message-ID: <416571.patch.e2e8874dc8fc@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/e2e8874dc8fcabf58eef46346c75869011028eb3
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index 6b36f599c23d..3eb51d54ff77 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -2,6 +2,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   lib,
 }:
 let
@@ -24,16 +25,13 @@ let
       #"-trimpath" added by default by buildGoModule
     ];
     env.CGO_ENABLED = 0;
-    /*
-      postInstall = ''
-        mkdir -p $out/etc/proxy-ns
-      '';
-    */
+    passthru.updateScript = nix-update-script { };
     meta = {
       description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
       mainProgram = "proxy-ns";
       homepage = "https://github.com/OkamiW/proxy-ns";
       license = with lib.licenses; [ gpl3Plus ];
+      maintainers = with lib.maintainers; [ deng232 ];
     };
   };
 in
