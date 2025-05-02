From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: fix darwin build
Date: Fri, 02 May 2025 14:00:49 +0000
Message-ID: <403637.patch.91f3112c8541@nixpkgs.nixlore.dev>
In-Reply-To: <403637@nixpkgs.nixlore.dev>
References: <403637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403637/commits/91f3112c8541d563247a88326c220168c2554103
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olm/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
index 0eded23b94fe..4f2570d1372f 100644
--- a/pkgs/by-name/ol/olm/package.nix
+++ b/pkgs/by-name/ol/olm/package.nix
@@ -1,11 +1,16 @@
 {
   lib,
   stdenv,
+  llvmPackages_18,
   fetchFromGitLab,
   cmake,
 }:
-
-stdenv.mkDerivation rec {
+let
+  # Specifically Clang 19.1.0 or later doesn't like `include/olm/list.hh`.
+  broken = stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "19.1.0";
+  chosenStdenv = if broken then llvmPackages_18.stdenv else stdenv;
+in
+chosenStdenv.mkDerivation rec {
   pname = "olm";
   version = "3.2.16";
 
