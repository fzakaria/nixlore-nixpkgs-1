From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] [squashme] remove unused/bad code
Date: Sat, 20 Jul 2024 04:35:54 +0000
Message-ID: <328582.patch.c494d17409ba@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/c494d17409bab08666a9dda600d4146dbbd9df45
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index fee9682685eb..80251015df11 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -248,12 +248,6 @@ let
         "bin/unxz"
       ];
     };
-    cacert = linkBS {
-      paths = [
-        "etc/ssl/certs"
-        "nix-support/setup-hook"
-      ];
-    };
     binutils-unwrapped = linkBS {
       name = "binutils";
       paths = map (str: "bin/" + str) [
@@ -425,7 +419,6 @@ in
           gzip
           bzip2
           xz
-          cacert
           ;
         binutils-unwrapped = builtins.removeAttrs bootstrapTools.binutils-unwrapped [ "src" ];
         fetchurl = import ../../build-support/fetchurl {
@@ -492,7 +485,6 @@ in
       # we can import bins and libs that DON'T get imported OR LINKED into the final stdenv from boot-0
       curl = prevStage.curlReal;
       curlReal = super.curl;
-      cacert = prevStage.cacert;
       inherit (prevStage)
         fetchurl
         python3
@@ -501,6 +493,7 @@ in
         cmake
         ninja
         ;
+      fetchurlReal = super.fetchurl;
       freebsd = super.freebsd.overrideScope (
         self': super': {
           locales = prevStage.freebsd.locales;
@@ -518,7 +511,7 @@ in
     overrides = prevStage: self: super: {
       __bootstrapArchive = bootstrapArchive;
       curl = prevStage.curlReal;
-      inherit (prevStage) fetchurl;
+      fetchurl = prevStage.fetchurlReal;
       freebsd = super.freebsd.overrideScope (
         self': super': { localesPrev = prevStage.freebsd.localesReal; }
       );
