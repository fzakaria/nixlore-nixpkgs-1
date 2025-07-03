From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: fix versionCheck on darwin
Date: Thu, 03 Jul 2025 08:45:19 +0000
Message-ID: <422013.patch.f4e4292ef62b@nixpkgs.nixlore.dev>
In-Reply-To: <422013@nixpkgs.nixlore.dev>
References: <422013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422013/commits/f4e4292ef62bf54b78d8b5e2758fbfb0e793bf91
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jellyfin-tui >= v1.2.1 checks data_dir() at startup.
On Darwin, data_dir() = ~/Library/Application Support, so we must ensure
it exists in preInstallCheck.

Refs:
- https://github.com/dhonus/jellyfin-tui/blob/refs/tags/v1.2.1/src/main.rs#L179-185
- https://docs.rs/dirs/latest/dirs/fn.data_dir.html
---
 pkgs/by-name/je/jellyfin-tui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index e4764ba129d5..090f063c0b6a 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
@@ -37,7 +38,9 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgramArg = "--version";
   versionCheckKeepEnvironment = [ "HOME" ];
   preInstallCheck = ''
-    mkdir -p $HOME/.local/share
+    mkdir -p "$HOME/${
+      if stdenv.buildPlatform.isDarwin then "Library/Application Support" else ".local/share"
+    }"
   '';
   doInstallCheck = true;
 
