From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mt-st: 1.3 -> 1.8
Date: Fri, 09 May 2025 07:51:32 +0000
Message-ID: <405502.patch.680ad736264d@nixpkgs.nixlore.dev>
In-Reply-To: <405502@nixpkgs.nixlore.dev>
References: <405502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405502/commits/680ad736264d122858db43807eae39bdfdacbb22
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/mt/mt-st/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mt/mt-st/package.nix b/pkgs/by-name/mt/mt-st/package.nix
index 532598a2e284..909bcd1afd51 100644
--- a/pkgs/by-name/mt/mt-st/package.nix
+++ b/pkgs/by-name/mt/mt-st/package.nix
@@ -1,21 +1,24 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation rec {
   pname = "mt-st";
-  version = "1.3";
+  version = "1.8";
 
-  src = fetchurl {
-    url = "https://github.com/iustin/mt-st/releases/download/mt-st-${version}/mt-st-${version}.tar.gz";
-    sha256 = "b552775326a327cdcc076c431c5cbc4f4e235ac7c41aa931ad83f94cccb9f6de";
+  src = fetchFromGitHub {
+    owner = "iustin";
+    repo = "mt-st";
+    tag = "v${version}";
+    hash = "sha256-Sl+/v+ko3K4npY/M49H1YDxqOMy923qcAkTohi5Xg70=";
   };
 
   installFlags = [
-    "PREFIX=$(out)"
-    "EXEC_PREFIX=$(out)"
+    "PREFIX="
+    "DESTDIR=$(out)"
+    "COMPLETIONINSTALLDIR=$(out)/share/bash-completion/completions"
   ];
 
   meta = {
