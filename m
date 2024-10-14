From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] qdirstat: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:15 +0000
Message-ID: <348577.patch.7c69261980bd@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/7c69261980bd5589ad1e50a610bfbdd950a03058
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 pkgs/by-name/qd/qdirstat/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdirstat/package.nix b/pkgs/by-name/qd/qdirstat/package.nix
index e933cafc2e80..04e6ae824f22 100644
--- a/pkgs/by-name/qd/qdirstat/package.nix
+++ b/pkgs/by-name/qd/qdirstat/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  stdenv,
   libsForQt5,
   coreutils,
   xdg-utils,
@@ -9,7 +10,7 @@
   perlPackages,
 }:
 
-libsForQt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "qdirstat";
   version = "1.9";
 
@@ -20,7 +21,12 @@ libsForQt5.mkDerivation rec {
     hash = "sha256-pwdmltHDNwUMx1FNOoiXl5Pna0zlKqahmicBCN6UVSU=";
   };
 
-  nativeBuildInputs = [ makeWrapper ] ++ (with libsForQt5; [ qmake ]);
+  nativeBuildInputs =
+    [ makeWrapper ]
+    ++ (with libsForQt5; [
+      qmake
+      wrapQtAppsHook
+    ]);
 
   buildInputs = [ perlPackages.perl ];
 
