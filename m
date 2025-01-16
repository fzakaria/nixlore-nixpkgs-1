From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhangul: fix cross build
Date: Thu, 16 Jan 2025 08:37:29 +0000
Message-ID: <374249.patch.7ac2597ee95e@nixpkgs.nixlore.dev>
In-Reply-To: <374249@nixpkgs.nixlore.dev>
References: <374249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374249/commits/7ac2597ee95e24acc852d8c4cacec97b1d95c9a1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhangul/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
index af66dc6c4997..f08e47b21d05 100644
--- a/pkgs/by-name/li/libhangul/package.nix
+++ b/pkgs/by-name/li/libhangul/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
     sha256 = "0ni9b0v70wkm0116na7ghv03pgxsfpfszhgyj3hld3bxamfal1ar";
   };
 
+  configureFlags = [
+    # detection doesn't work for cross builds
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ];
+
   meta = with lib; {
     description = "Core algorithm library for Korean input routines";
     mainProgram = "hangul";
