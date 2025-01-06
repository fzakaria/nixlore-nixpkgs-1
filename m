From: "William Johansson" <radar@radhuset.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcem: fix GCC 14 build
Date: Mon, 06 Jan 2025 21:00:26 +0000
Message-ID: <371552.patch.682cbc848f6a@nixpkgs.nixlore.dev>
In-Reply-To: <371552@nixpkgs.nixlore.dev>
References: <371552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371552/commits/682cbc848f6ac766453c00dfebf899a81c247000
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcem/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pc/pcem/package.nix b/pkgs/by-name/pc/pcem/package.nix
index d3b49edf76f1..249c3cdcb947 100644
--- a/pkgs/by-name/pc/pcem/package.nix
+++ b/pkgs/by-name/pc/pcem/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     ++ lib.optional withNetworking "--enable-networking"
     ++ lib.optional withALSA "--enable-alsa";
 
+  # Fix GCC 14 build
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";
+
   meta = with lib; {
     description = "Emulator for IBM PC computers and clones";
     mainProgram = "pcem";
