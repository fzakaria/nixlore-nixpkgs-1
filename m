From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] glib: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:27 +0000
Message-ID: <271568.patch.023da7d2599c@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/023da7d2599cef2ea8849a000304452416c30863
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/libraries/glib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index f4ac17c0f059..facf44ef483e 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -12,7 +12,7 @@
 , zlib
 , libffi
 , pcre2
-, libelf
+, elfutils
 , gnome
 , libselinux
 , bash
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   setupHook = ./setup-hook.sh;
 
   buildInputs = [
-    libelf
+    elfutils
     finalAttrs.setupHook
     pcre2
   ] ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
