From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.knowYourCG: fix build
Date: Fri, 25 Apr 2025 08:36:55 +0000
Message-ID: <401674.patch.569efb90e7e4@nixpkgs.nixlore.dev>
In-Reply-To: <401674@nixpkgs.nixlore.dev>
References: <401674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401674/commits/569efb90e7e4fe4ace0a9a28e5ff8c88ad19841a
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added sys deps
Requires updated bioc experiment packages
---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 57f222fa658d..35a64ef6b2e1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1000,6 +1000,10 @@ let
       libdeflate
     ];
     island = [ pkgs.gsl.dev ];
+    knowYourCG = with pkgs; [
+      zlib.dev
+      ncurses.dev
+    ];
     svKomodo = [ pkgs.which ];
     ulid = [ pkgs.zlib.dev ];
     unrtf = with pkgs; [
