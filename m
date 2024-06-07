From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmi: fix darwin build
Date: Fri, 07 Jun 2024 05:01:00 +0000
Message-ID: <317912.patch.038dd25af13b@nixpkgs.nixlore.dev>
In-Reply-To: <317912@nixpkgs.nixlore.dev>
References: <317912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317912/commits/038dd25af13bbf6e335eb5ccdc4f08b2e4a6b430
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library requires C std 89 to compile. Clang defaults to newer these
days.

(cherry picked from commit 42ccbf2dea5a261ad4a5a5347199e7a6d4e88446)
---
 pkgs/development/libraries/libxmi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libxmi/default.nix b/pkgs/development/libraries/libxmi/default.nix
index 2d2a0089c443..2446df52a2bc 100644
--- a/pkgs/development/libraries/libxmi/default.nix
+++ b/pkgs/development/libraries/libxmi/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "03d4ikh29l38rl1wavb0icw7m5pp7yilnv7bb2k8qij1dinsymlx";
   };
 
+  CFLAGS = "-std=gnu89";
+
   # For the x86_64 GNU/Linux arch to be recognized by 'configure'
   preConfigure = "cp ${libtool}/share/libtool/build-aux/config.sub .";
 
