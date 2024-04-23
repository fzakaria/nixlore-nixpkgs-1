From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/71] digikam: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:41 +0000
Message-ID: <306172.patch.9a7363d7e262@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/9a7363d7e2622069f2255744a112fdc9d01c05a7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digikam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index dabd19fc9a5c..011ee1915aea 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     opencv
+    (lib.getOutput "cxxdev" opencv)
     libtiff
     libpng
     # TODO: Figure out how on earth to get it to pick up libjpeg8 for
