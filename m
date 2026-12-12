From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vectoroids: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:46 +0000
Message-ID: <601254.patch.04ec8bbde0bf@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/04ec8bbde0bf6ae8b43404e877d39632d1e51696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectoroids/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/vectoroids/package.nix b/pkgs/by-name/ve/vectoroids/package.nix
index 685f656260c1..e761ad939888 100644
--- a/pkgs/by-name/ve/vectoroids/package.nix
+++ b/pkgs/by-name/ve/vectoroids/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aLV4rrNuLKODYGD+0UBAQeQKKCNlFOX2g5CcjjkCWyQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     SDL2_image
@@ -24,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     sed -i s,/usr/local,$out, Makefile
+    substituteInPlace Makefile \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
     mkdir -p $out/bin
   '';
 
