From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins: add test to ensure compatibility with dprint CLI
Date: Thu, 02 Jan 2025 11:10:20 +0000
Message-ID: <370188.patch.f152975a338b@nixpkgs.nixlore.dev>
In-Reply-To: <370188@nixpkgs.nixlore.dev>
References: <370188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370188/commits/f152975a338b98227b6af20edcf7e152bf164ff7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dprint CLI and the plugins have schema versions.
Especially old CLI with new plugins often made errors.
This commit aims to prevent it in nixpkgs.

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/dp/dprint/plugins/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index cefe95973b8d..59f0e17eecff 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -1,4 +1,8 @@
-{ lib, fetchurl }:
+{
+  lib,
+  fetchurl,
+  dprint,
+}:
 let
   mkDprintPlugin =
     {
@@ -26,6 +30,12 @@ let
         updateScript = ./update-plugins.py;
         inherit initConfig updateUrl;
       };
+      nativeBuildInputs = [ dprint ];
+      postFetch = ''
+        export DPRINT_CACHE_DIR="$(mktemp -d)"
+        cd "$(mktemp -d)"
+        dprint check --allow-no-files --plugins "$downloadedFile"
+      '';
     };
   inherit (lib)
     filterAttrs
