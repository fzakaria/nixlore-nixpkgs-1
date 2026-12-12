From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] session-desktop: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:17:27 +0000
Message-ID: <601306.patch.5b91be61d570@nixpkgs.nixlore.dev>
In-Reply-To: <601306@nixpkgs.nixlore.dev>
References: <601306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601306/commits/5b91be61d5705a965d8b5378c6b6001b47386fd7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/session-desktop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index 78ff4b2c8fce..fa1087518789 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -4,6 +4,7 @@
   makeDesktopItem,
   copyDesktopItems,
   stdenv,
+  bashNonInteractive,
   makeWrapper,
   replaceVars,
   pnpm_10,
@@ -114,6 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv package.json.new package.json
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
@@ -129,6 +132,10 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.autoSignDarwinBinariesHook
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of the node_modules/.bin shims
+  ];
+
   env = {
     npm_config_nodedir = electron.headers;
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
