From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dns-root-data: simplify
Date: Mon, 14 Apr 2025 11:57:00 +0000
Message-ID: <398552.patch.c0d920a660e3@nixpkgs.nixlore.dev>
In-Reply-To: <398552@nixpkgs.nixlore.dev>
References: <398552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398552/commits/c0d920a660e3b7d0692f0d8b3efd8137b2e6db4e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-root-data/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dn/dns-root-data/package.nix b/pkgs/by-name/dn/dns-root-data/package.nix
index 76c420f7d056..291d33e9e506 100644
--- a/pkgs/by-name/dn/dns-root-data/package.nix
+++ b/pkgs/by-name/dn/dns-root-data/package.nix
@@ -5,7 +5,6 @@
 }:
 
 let
-
   rootHints = fetchurl {
     # Original source https://www.internic.net/domain/named.root
     # occasionally suffers from pointless hash changes,
@@ -16,12 +15,7 @@ let
     ];
     hash = "sha256-4lG/uPnNHBNIZ/XIeDM1w3iukrpeW0JIjTnGSwkJ8U4=";
   };
-
-  rootKey = ./root.key;
-  rootDs = ./root.ds;
-
 in
-
 stdenv.mkDerivation {
   pname = "dns-root-data";
   version = "2024-06-20";
@@ -29,8 +23,8 @@ stdenv.mkDerivation {
   buildCommand = ''
     mkdir $out
     cp ${rootHints} $out/root.hints
-    cp ${rootKey} $out/root.key
-    cp ${rootDs} $out/root.ds
+    cp ${./root.key} $out/root.key
+    cp ${./root.ds} $out/root.ds
   '';
 
   meta = with lib; {
