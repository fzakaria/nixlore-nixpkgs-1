From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] vcpkg: add 'doWrap' flag
Date: Mon, 01 Jul 2024 18:24:40 +0000
Message-ID: <323866.patch.02fa2febc31d@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866/commits/02fa2febc31d90adcfd6594e95775bafde448327
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index 4618d7c7b7b4..1f36ab264bf1 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -3,6 +3,7 @@
 , lib
 , vcpkg-tool
 , makeWrapper
+, doWrap ? true
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -34,8 +35,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       mkdir -p "$out/bin" "$out/share/vcpkg/scripts/buildsystems"
       cp --preserve=mode -r ./{docs,ports,triplets,scripts,.vcpkg-root,versions,LICENSE.txt} "$out/share/vcpkg/"
 
-      makeWrapper "${vcpkg-tool}/bin/vcpkg" "$out/bin/vcpkg" \
-        --set-default VCPKG_ROOT "$out/share/vcpkg"
+      ${lib.optionalString doWrap ''
+        makeWrapper "${vcpkg-tool}/bin/vcpkg" "$out/bin/vcpkg" \
+          --set-default VCPKG_ROOT "$out/share/vcpkg"
+      ''}
 
       ln -s "$out/bin/vcpkg" "$out/share/vcpkg/vcpkg"
       touch "$out/share/vcpkg/vcpkg.disable-metrics"
