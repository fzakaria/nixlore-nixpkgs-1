From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] fix missed format
Date: Sat, 14 Jun 2025 02:01:09 +0000
Message-ID: <416571.patch.8d0b4769a44b@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/8d0b4769a44b30ba2639731997adc6088b73d2b2
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index d5a921831e5a..a9c94252c4cc 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -1,5 +1,5 @@
 #https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
-{ buildGoModule, fetchFromGitHub,lib }:
+{ buildGoModule, fetchFromGitHub, lib }:
 let
   proxyns = buildGoModule rec {
     name = "proxy-ns";
@@ -11,7 +11,7 @@ let
       rev = "v${version}";
       hash = "sha256-km+Rd3oXeyOX7wCoLL9f67AU/AVZTuGlvU0jtgTvgJE=";
     };
-    ldflags = [ "-s" "-w"];
+    ldflags = [ "-s" "-w" ];
     GOFLAGS = [
       "-buildvcs=false"
       #"-trimpath" added by default by buildGoModule
@@ -20,11 +20,11 @@ let
       mkdir -p $out/etc/proxy-ns
     '';
     meta = {
-       description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
-       mainProgram = "proxy-ns";
-       homepage = "https://github.com/OkamiW/proxy-ns";
-       license = with lib.licenses; [ gpl3Plus ];
-     };
+      description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
+      mainProgram = "proxy-ns";
+      homepage = "https://github.com/OkamiW/proxy-ns";
+      license = with lib.licenses; [ gpl3Plus ];
+    };
   };
 in
 proxyns
