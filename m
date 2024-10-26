From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] telegram-bot-api: refactor meta, format using nixfmt-rfc-style
Date: Sat, 26 Oct 2024 00:15:51 +0000
Message-ID: <351309.patch.bc50b936690c@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/bc50b936690caaac727f611adf7f429cdf8a0cbe
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-bot-api/package.nix | 31 +++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
index dce7eea0ccd6..97e96a199911 100644
--- a/pkgs/by-name/te/telegram-bot-api/package.nix
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, cmake, gperf, openssl, zlib }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gperf,
+  openssl,
+  zlib,
+}:
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
@@ -12,15 +20,24 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake gperf ];
-  buildInputs = [ openssl zlib ];
+  nativeBuildInputs = [
+    cmake
+    gperf
+  ];
+  buildInputs = [
+    openssl
+    zlib
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Telegram Bot API server";
     homepage = "https://github.com/tdlib/telegram-bot-api";
-    license = licenses.boost;
-    maintainers = with maintainers; [ Anillc Forden ];
-    platforms = platforms.all;
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [
+      Anillc
+      Forden
+    ];
+    platforms = lib.platforms.all;
     mainProgram = "telegram-bot-api";
   };
 }
