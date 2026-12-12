From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse-sounds-manager: 2.2.1.953 -> 2.3.0.984
Date: Sat, 12 Dec 2026 14:57:09 +0000
Message-ID: <601387.patch.dc2f993d7e1d@nixpkgs.nixlore.dev>
In-Reply-To: <601387@nixpkgs.nixlore.dev>
References: <601387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601387/commits/dc2f993d7e1d62cfe7cc0b349c3fe1a76c88bde6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d2da4e4265170897a754568bcfe5a3949e368c0)
---
 pkgs/by-name/mu/muse-sounds-manager/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index cc85d539d1a3..4575a78b0d27 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -13,17 +13,16 @@
   libice,
   libsm,
   openssl,
-  xdg-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "muse-sounds-manager";
-  version = "2.2.1.953";
+  version = "2.3.0.984";
 
   # Permalink from https://support.musehub.com/en/articles/15070607-changelog
   src = fetchurl {
     url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz";
-    hash = "sha256-y7fKHh2pG8uT4p0vq20rsW8bSAp1mepkd2sW/06N3EI=";
+    hash = "sha256-oSHNt64RXqogzvwNrfgk/we8qCztnuVcBS8S2iWKUgQ=";
   };
 
   nativeBuildInputs = [
@@ -59,10 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = ''
-    ln -s ${xdg-utils}/bin/xdg-open $out/bin/open
-  '';
-
   dontStrip = true;
 
   meta = {
