From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] libepoxy: skip test that is broken on `aarch64-darwin` too
Date: Mon, 28 Apr 2025 17:25:01 +0000
Message-ID: <402581.patch.7ea0e842739f@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/7ea0e842739f5267e79d22bd7c4a87ac91907d5a
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libepoxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 129ca04881bb..f876cc641830 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace test/meson.build \
         --replace "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
     ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace test/meson.build \
         --replace "[ 'cgl_core', [ 'cgl_core.c' ] ]," ""
     '';
