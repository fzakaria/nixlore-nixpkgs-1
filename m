From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] fish-fillets-ng: fix cross / strictDeps build
Date: Thu, 02 Jan 2025 14:38:38 +0000
Message-ID: <370256.patch.a7b52c47963f@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/a7b52c47963f68a4c8b7acf3bcc6e635ec68e240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-fillets-ng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/fish-fillets-ng/package.nix b/pkgs/by-name/fi/fish-fillets-ng/package.nix
index 7a0a88f9739d..73011c6bafd3 100644
--- a/pkgs/by-name/fi/fish-fillets-ng/package.nix
+++ b/pkgs/by-name/fi/fish-fillets-ng/package.nix
@@ -37,6 +37,13 @@ stdenv.mkDerivation rec {
     SDL_ttf
   ];
 
+  # pass in correct sdl-config for cross builds
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+
+  makeFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "fish-fillets-ng";
