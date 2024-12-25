From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmsolver: fix build with gcc-14
Date: Wed, 25 Dec 2024 20:56:57 +0000
Message-ID: <368190.patch.dcb06064e0b2@nixpkgs.nixlore.dev>
In-Reply-To: <368190@nixpkgs.nixlore.dev>
References: <368190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368190/commits/dcb06064e0b27d00b436545d6b21cc24155f6c2e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmsolver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pc/pcmsolver/package.nix b/pkgs/by-name/pc/pcmsolver/package.nix
index 7572e14c3dfd..3f4ffd2bd9a9 100644
--- a/pkgs/by-name/pc/pcmsolver/package.nix
+++ b/pkgs/by-name/pc/pcmsolver/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  # Required for build with gcc-14
+  env.NIX_CFLAGS_COMPILE = "-std=c++14";
+
   cmakeFlags = [ "-DENABLE_OPENMP=ON" ];
 
   hardeningDisable = [ "format" ];
