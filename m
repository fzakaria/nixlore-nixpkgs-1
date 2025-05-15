From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacreader: user correct `poppler` depend
Date: Thu, 15 May 2025 18:35:31 +0000
Message-ID: <407422.patch.b61a9d9632b4@nixpkgs.nixlore.dev>
In-Reply-To: <407422@nixpkgs.nixlore.dev>
References: <407422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407422/commits/b61a9d9632b41f2ab50a2130467dbde3f0410e83
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage `poppler` build fails in `master` as
https://hydra.nixos.org/build/297110222:

```
Project ERROR: Could not find poppler-qt5
```
---
 pkgs/applications/graphics/yacreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
index 8c6f7f854d42..33a06d30ec71 100644
--- a/pkgs/applications/graphics/yacreader/default.nix
+++ b/pkgs/applications/graphics/yacreader/default.nix
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
     libsForQt5.wrapQtAppsHook
   ];
   buildInputs = [
-    poppler
     libunarr
     libGLU
+    libsForQt5.poppler
     libsForQt5.qtmultimedia
     libsForQt5.qtscript
   ];
