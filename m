From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpvc: rework
Date: Mon, 05 Feb 2024 23:35:59 +0000
Message-ID: <286590.patch.a5875f7a7bc6@nixpkgs.nixlore.dev>
In-Reply-To: <286590@nixpkgs.nixlore.dev>
References: <286590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286590/commits/a5875f7a7bc6e924b9488308827cc90105323f50
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- align input set
- finalAttrs
- strictDeps
- remove nested with
---
 pkgs/by-name/mp/mpvc/package.nix | 39 ++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mp/mpvc/package.nix b/pkgs/by-name/mp/mpvc/package.nix
index 5182b53faa9a..ccef34088b98 100644
--- a/pkgs/by-name/mp/mpvc/package.nix
+++ b/pkgs/by-name/mp/mpvc/package.nix
@@ -1,32 +1,43 @@
-{ lib, stdenv, socat, fetchFromGitHub, makeWrapper }:
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  socat,
+  stdenv,
+  testers,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mpvc";
   version = "1.3";
 
   src = fetchFromGitHub {
     owner = "lwilletts";
     repo = "mpvc";
-    rev = version;
-    sha256 = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
+    rev = finalAttrs.version;
+    hash = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ socat ];
+
   makeFlags = [ "PREFIX=$(out)" ];
+
   installFlags = [ "PREFIX=$(out)" ];
 
+  strictDeps = true;
+
   postInstall = ''
-    wrapProgram $out/bin/mpvc --prefix PATH : "${socat}/bin/"
+    wrapProgram $out/bin/mpvc --prefix PATH : "${lib.getBin socat}/"
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ socat ];
-
-  meta = with lib; {
+  meta = {
+    homepage = "https://github.com/lwilletts/mpvc";
     description = "Mpc-like control interface for mpv";
+    license = lib.licenses.mit;
     mainProgram = "mpvc";
-    homepage = "https://github.com/lwilletts/mpvc";
-    license = licenses.mit;
-    maintainers = [ maintainers.neeasade ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ neeasade ];
+    platforms = lib.platforms.linux;
   };
-}
+})
