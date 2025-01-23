From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postprocessd: pull in missing `libtiff` dependency
Date: Thu, 23 Jan 2025 12:38:48 +0000
Message-ID: <376101.patch.adc034eb5cd1@nixpkgs.nixlore.dev>
In-Reply-To: <376101@nixpkgs.nixlore.dev>
References: <376101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376101/commits/adc034eb5cd1c9c715c7ed508a5f7272dc20d356
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing since a03cc600ddeb621653979429637053a8a537776c.
---
 pkgs/by-name/po/postprocessd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/postprocessd/package.nix b/pkgs/by-name/po/postprocessd/package.nix
index ef74fd7ad53b..5545534a02cc 100644
--- a/pkgs/by-name/po/postprocessd/package.nix
+++ b/pkgs/by-name/po/postprocessd/package.nix
@@ -3,6 +3,7 @@
   fetchFromSourcehut,
   libexif,
   libraw,
+  libtiff,
   meson,
   ninja,
   opencv4,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libexif
     libraw
+    libtiff
     opencv4
   ];
 
