From: "Stan Papadopoulos" <papadopoulos@faccts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molden: fix GCC 14 build
Date: Mon, 13 Jan 2025 16:47:57 +0000
Message-ID: <373499.patch.1706ef6e5145@nixpkgs.nixlore.dev>
In-Reply-To: <373499@nixpkgs.nixlore.dev>
References: <373499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373499/commits/1706ef6e5145c8db0a5d505e5196aa3397cb0c56
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molden/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/molden/package.nix b/pkgs/by-name/mo/molden/package.nix
index 0d46797fc0b1..7ca292390b95 100644
--- a/pkgs/by-name/mo/molden/package.nix
+++ b/pkgs/by-name/mo/molden/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation rec {
 
   patches = [ ./dont_register_file_types.patch ];
 
+  # fix build with GCC 14
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int -Wno-return-mismatch";
+
   postPatch = ''
     substituteInPlace ./makefile --replace '-L/usr/X11R6/lib'  "" \
                                  --replace '-I/usr/X11R6/include' "" \
