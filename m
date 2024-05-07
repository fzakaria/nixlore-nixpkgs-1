From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-desktop: run with --in-process-gpu flag
Date: Tue, 07 May 2024 23:36:14 +0000
Message-ID: <309975.patch.3dcb8c474095@nixpkgs.nixlore.dev>
In-Reply-To: <309975@nixpkgs.nixlore.dev>
References: <309975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309975/commits/3dcb8c474095d3530e66491412fbaac54807c633
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index e42eed4589c1..1cb01d8ef7f5 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -47,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeShellWrapper '${lib.getExe electron}' $out/bin/tetrio \
       --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}" \
-      --add-flags $out/share/TETR.IO/app.asar
+      --add-flags $out/share/TETR.IO/app.asar \
+      --add-flags '--in-process-gpu' # workaround for webGL crashes on some setups https://github.com/tetrio/issues/issues/1268#issuecomment-2097226212
   '';
 
   meta = {
