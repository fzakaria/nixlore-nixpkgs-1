From: "papanito" <papanito@wyssmann.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-keyboard: 3.2.14 -> 4.6.2
Date: Sun, 25 Aug 2024 16:23:58 +0000
Message-ID: <337287.patch.67641fd8d425@nixpkgs.nixlore.dev>
In-Reply-To: <337287@nixpkgs.nixlore.dev>
References: <337287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337287/commits/67641fd8d425aa8a56b182091d195bf576c6e293
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #337072
---
 pkgs/os-specific/linux/tuxedo-keyboard/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
index 2e0a13846f32..fa5b74132988 100644
--- a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, kernel, linuxHeaders, pahole }:
+{ lib, stdenv, fetchFromGitLab, kernel, linuxHeaders, pahole }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-keyboard-${kernel.version}";
-  version = "3.2.14";
+  version = "4.6.2";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
     owner = "tuxedocomputers";
-    repo = "tuxedo-keyboard";
+    repo = "development/packages/tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L3NsUUKA/snUcRWwlZidsBiTznhfulNldidEDDmNOkw=";
+    hash = "sha256-HS/KGhgFW0vO2SSFYSdseQBhAZC70eAx9JvRgR6e6qs=";
   };
 
   buildInputs = [
