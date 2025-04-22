From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mlv-app: add update script
Date: Tue, 22 Apr 2025 03:15:18 +0000
Message-ID: <400723.patch.6c7a54dfa415@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723/commits/6c7a54dfa41571b21ed32236d080307bc7078eb3
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlv-app/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
index 390521b5fa92..9be0365f2bd9 100644
--- a/pkgs/by-name/ml/mlv-app/package.nix
+++ b/pkgs/by-name/ml/mlv-app/package.nix
@@ -6,6 +6,7 @@
   libsForQt5,
   writableTmpDirAsHomeHook,
   ffmpeg-headless,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  updateScript = nix-update-script { };
+
   meta = {
     description = "All in one MLV processing app that is pretty great";
     homepage = "https://mlv.app";
