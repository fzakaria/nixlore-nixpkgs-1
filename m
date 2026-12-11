From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] warzone2100: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:40 +0000
Message-ID: <600691.patch.323567c3632a@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/323567c3632a6c9dd8ec954c974c05fc006ee8cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warzone2100/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 98a1d039783d..800c0df2a743 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -75,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     sdl3
     libtheora
@@ -132,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # Alternatively, we could have set CMAKE_INSTALL_BINDIR to "bin".
     "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
+    # Detection of the cURL SSL backends
+    "-DCURL_CONFIG_EXECUTABLE=${lib.getExe' (lib.getDev curl) "curl-config"}"
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "-P../configure_mac.cmake";
 
