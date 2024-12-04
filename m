From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: fix and enable strictDeps
Date: Wed, 04 Dec 2024 17:49:43 +0000
Message-ID: <361823.patch.a4113d92a27b@nixpkgs.nixlore.dev>
In-Reply-To: <361823@nixpkgs.nixlore.dev>
References: <361823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361823/commits/a4113d92a27bd283016a2c85eaea057fa5356902
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wget/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index 3bf64898b6f4..69eebc4f1d41 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
       perlPackages.perl
     ];
 
+  strictDeps = true;
+
   configureFlags =
     [
       (lib.withFeatureAs withOpenssl "ssl" "openssl")
@@ -101,7 +103,8 @@ stdenv.mkDerivation rec {
         sed -i 's/^exit/exit 77 #/' $f
       done
     '';
-  checkInputs =
+
+  nativeCheckInputs =
     [
       perlPackages.HTTPDaemon
       python3
