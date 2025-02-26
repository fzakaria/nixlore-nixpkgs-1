From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: use regular wrapper
Date: Wed, 26 Feb 2025 02:05:24 +0000
Message-ID: <385148.patch.31f0a8b6fae8@nixpkgs.nixlore.dev>
In-Reply-To: <385148@nixpkgs.nixlore.dev>
References: <385148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385148/commits/31f0a8b6fae8c82e14126b31c91ecc31ec28fa89
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #377863 introduced `makeBinaryWrapper` which is incompatible to how
native messaging hosts are being configured since they use the `--run`
argument.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index cb07aa462ca0..9f45eacd94c4 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, makeDesktopItem, makeBinaryWrapper, lndir, config
+{ stdenv, lib, makeDesktopItem, makeWrapper, lndir, config
 , buildPackages
 , jq, xdg-utils, writeText
 
@@ -219,7 +219,7 @@ let
               };
             }));
 
-      nativeBuildInputs = [ makeBinaryWrapper lndir jq ];
+      nativeBuildInputs = [ makeWrapper lndir jq ];
       buildInputs = [ browser.gtk3 ];
 
       makeWrapperArgs = [
