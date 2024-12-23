From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: build the grpc gem with gcc13
Date: Mon, 23 Dec 2024 17:20:04 +0000
Message-ID: <367707.patch.0c069d4dbf27@nixpkgs.nixlore.dev>
In-Reply-To: <367707@nixpkgs.nixlore.dev>
References: <367707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367707/commits/0c069d4dbf27b9fbe69bbe106fbe755015967b98
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit hacky; feel free to improve.
Broken by switching the default stdenv to gcc14.
---
 pkgs/applications/version-management/gitlab/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index bf9353f5d15a..ec23c1355462 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -24,6 +24,7 @@
   cargo,
   rustc,
   rustPlatform,
+  gcc13,
 
   # gpgme
   pkg-config,
@@ -57,6 +58,10 @@ let
     gemdir = ./rubyEnv;
     gemset = import (gemdir + "/gemset.nix") src;
     gemConfig = defaultGemConfig // {
+      # https://github.com/grpc/grpc/issues/35945
+      grpc = attrs: {
+        nativeBuildInputs = [ gcc13 ];
+      };
       gpgme = attrs: {
         nativeBuildInputs = [ pkg-config ];
       };
