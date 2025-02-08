From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rog-control-center: fix libxkbcommon.so not found crash
Date: Sat, 08 Feb 2025 01:07:23 +0000
Message-ID: <380250.patch.d8646f1a35ef@nixpkgs.nixlore.dev>
In-Reply-To: <380250@nixpkgs.nixlore.dev>
References: <380250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380250/commits/d8646f1a35eff90922edf84a532c63e3fca0ad64
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asusctl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 9ccab48bdaca..9e3fe7db571b 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -88,6 +88,9 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     make prefix=$out install-data
+
+    patchelf $out/bin/rog-control-center \
+      --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
   '';
 
   meta = with lib; {
