From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 2.33.8 -> 2.33.12
Date: Thu, 08 May 2025 19:28:19 +0000
Message-ID: <405338.patch.cf322387e183@nixpkgs.nixlore.dev>
In-Reply-To: <405338@nixpkgs.nixlore.dev>
References: <405338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405338/commits/cf322387e183b4b996d3f68d42fb5299e8438f27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reqable/reqable-app/compare/2.33.8...2.33.12
---
 pkgs/by-name/re/reqable/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 1af746e697a1..8efa788b66fc 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -23,15 +23,16 @@
   pango,
   util-linux,
   xz,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "2.33.8";
+  version = "2.33.12";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-YCuJpTDJNAHBhTrxl5qvtFnUm4VzhkJ66gaKHhWVBEU=";
+    hash = "sha256-LCHeJUzTRjl/lh3PWygZV0Rd3AxJEGlTkVrI/5l+Go4=";
   };
 
   nativeBuildInputs = [
@@ -77,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : $out/share/reqable/lib
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Generation API debugging and testing one-stop solution";
     homepage = "https://reqable.com";
