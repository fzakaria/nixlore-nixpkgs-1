From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: work around build failure with go 1.23
Date: Thu, 02 Jan 2025 23:13:24 +0000
Message-ID: <370417.patch.35e066936d56@nixpkgs.nixlore.dev>
In-Reply-To: <370417@nixpkgs.nixlore.dev>
References: <370417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370417/commits/35e066936d567a4627a4a8f7fc7235d3f5ae10ce
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #351955
---
 pkgs/by-name/pu/pulumi/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 6cbb1c81d58c..a59203394e66 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  buildGo122Module,
   coreutils,
   fetchFromGitHub,
   fetchpatch,
@@ -14,7 +14,12 @@
   pulumiPackages,
 }:
 
-buildGoModule rec {
+# Using go 1.22 as pulumi 3.122.0 will not build with 1.23.
+# Issue: https://github.com/NixOS/nixpkgs/issues/351955
+# Upgrading pulumi version should fix it, but requires more involved changes, so
+# this is a temporary workaround.
+# Upgrade: https://github.com/NixOS/nixpkgs/pull/352221
+buildGo122Module rec {
   pname = "pulumi";
   version = "3.122.0";
 
