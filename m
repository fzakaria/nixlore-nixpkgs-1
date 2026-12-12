From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] profanity: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:07:34 +0000
Message-ID: <601251.patch.6cd9aef95354@nixpkgs.nixlore.dev>
In-Reply-To: <601251@nixpkgs.nixlore.dev>
References: <601251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601251/commits/6cd9aef95354d055f6cb6edcde22d546cf0602d9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/profanity/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/profanity/package.nix b/pkgs/by-name/pr/profanity/package.nix
index ac01e6004c39..04e036edf520 100644
--- a/pkgs/by-name/pr/profanity/package.nix
+++ b/pkgs/by-name/pr/profanity/package.nix
@@ -60,10 +60,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     pkg-config
     ninja
+  ]
+  # Checked by find_program in meson.build; profanity runs it from PATH
+  ++ lib.optionals (notifySupport && stdenv.hostPlatform.isDarwin) [
+    terminal-notifier
   ];
 
   buildInputs = [
@@ -85,9 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals pluginSupport [
     lua5_5
   ]
-  ++ lib.optionals (notifySupport && stdenv.hostPlatform.isDarwin) [
-    terminal-notifier
-  ]
   ++ lib.optionals omemoSupport [
     libsignal-protocol-c
     libgcrypt
