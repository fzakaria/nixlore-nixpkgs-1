From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: Fix eval for utillinux alias/removal
Date: Wed, 23 Oct 2024 15:35:15 +0000
Message-ID: <350735.patch.0b2386f4de1c@nixpkgs.nixlore.dev>
In-Reply-To: <350735@nixpkgs.nixlore.dev>
References: <350735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350735/commits/0b2386f4de1c5ca68ea90e41db4e3f0dca8e16be
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be changing generated code, but the packaging will be
re-done in https://github.com/NixOS/nixpkgs/pull/336530 anyway.
---
 pkgs/development/web/netlify-cli/node-env.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/web/netlify-cli/node-env.nix b/pkgs/development/web/netlify-cli/node-env.nix
index eb94495aeba3..20faf3373bf0 100644
--- a/pkgs/development/web/netlify-cli/node-env.nix
+++ b/pkgs/development/web/netlify-cli/node-env.nix
@@ -3,8 +3,7 @@
 {lib, stdenv, nodejs, python2, pkgs, libtool, runCommand, writeTextFile, writeShellScript}:
 
 let
-  # Workaround to cope with utillinux in Nixpkgs 20.09 and util-linux in Nixpkgs master
-  utillinux = if pkgs ? utillinux then pkgs.utillinux else pkgs.util-linux;
+  utillinux = pkgs.util-linux;
 
   python = if nodejs ? python then nodejs.python else python2;
 
