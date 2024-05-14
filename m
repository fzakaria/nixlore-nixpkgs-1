From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: Fix build on native FreeBSD
Date: Tue, 14 May 2024 23:16:23 +0000
Message-ID: <311781.patch.8d318cdd488a@nixpkgs.nixlore.dev>
In-Reply-To: <311781@nixpkgs.nixlore.dev>
References: <311781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311781/commits/8d318cdd488a979ebbc484788c05ef82f49aa6d9
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 2d383c876cba..d0bcf99339b9 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Only the C compiler, and explicitly not C++ compiler needs this flag on solaris:
   CFLAGS = lib.optionalString stdenv.isSunOS "-D_XOPEN_SOURCE_EXTENDED";
 
+  LDFLAGS = lib.optionalString
+    (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "17")
+      "-Wl,--undefined-version";
+
   strictDeps = true;
 
   nativeBuildInputs = [
