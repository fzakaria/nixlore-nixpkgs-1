From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-libflame: fix build with gcc-14
Date: Mon, 05 May 2025 19:44:37 +0000
Message-ID: <404458.patch.6b803d782001@nixpkgs.nixlore.dev>
In-Reply-To: <404458@nixpkgs.nixlore.dev>
References: <404458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404458/commits/6b803d782001fdff8f39534e3804cb8a1644fae3
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-libflame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/am/amd-libflame/package.nix b/pkgs/by-name/am/amd-libflame/package.nix
index 6022742e05fc..d4828e66c4e9 100644
--- a/pkgs/by-name/am/amd-libflame/package.nix
+++ b/pkgs/by-name/am/amd-libflame/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     substituteInPlace CMakeLists.txt --replace '-mtune=native' ""
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+
   passthru = {
     inherit blas64;
   };
