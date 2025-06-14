From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] add meta
Date: Sat, 14 Jun 2025 02:01:07 +0000
Message-ID: <416571.patch.ee5e10b92123@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/ee5e10b921231f5bd6aac5f6790640206faf9b2b
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxy-ns/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index 7d44afb6cb6a..d5a921831e5a 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -1,5 +1,5 @@
 #https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
-{ buildGoModule, fetchFromGitHub, }:
+{ buildGoModule, fetchFromGitHub,lib }:
 let
   proxyns = buildGoModule rec {
     name = "proxy-ns";
@@ -19,6 +19,12 @@ let
     postInstall = ''
       mkdir -p $out/etc/proxy-ns
     '';
+    meta = {
+       description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
+       mainProgram = "proxy-ns";
+       homepage = "https://github.com/OkamiW/proxy-ns";
+       license = with lib.licenses; [ gpl3Plus ];
+     };
   };
 in
 proxyns
