From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] n8n: cleanup
Date: Fri, 13 Dec 2024 15:19:08 +0000
Message-ID: <364947.patch.e426adf4b63d@nixpkgs.nixlore.dev>
In-Reply-To: <364947@nixpkgs.nixlore.dev>
References: <364947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364947/commits/e426adf4b63d61152bb8a066c4d264eec84d933c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index ccb07376bbf7..248933811cfa 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -7,7 +7,6 @@
   pnpm,
   python3,
   node-gyp,
-  cacert,
   xcbuild,
   libkrb5,
   libmongocrypt,
@@ -22,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
-    rev = "n8n@${finalAttrs.version}";
+    tag = "n8n@${finalAttrs.version}";
     hash = "sha256-GIA2y81nuKWe1zuZQ99oczQtQWStyT1Qh3bZ1oe8me4=";
   };
 
@@ -35,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm.configHook
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
-    cacert # required for rustls-native-certs (dependency of turbo build tool)
     makeWrapper
   ] ++ lib.optional stdenv.hostPlatform.isDarwin [ xcbuild ];
 
@@ -95,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       Easily automate tasks across different services.
     '';
     homepage = "https://n8n.io";
-    changelog = "https://github.com/n8n-io/n8n/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/n8n-io/n8n/releases/tag/n8n@${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       gepbird
     ];
