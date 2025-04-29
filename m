From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pxlib: drop
Date: Tue, 29 Apr 2025 01:07:07 +0000
Message-ID: <402697.patch.e7b96066b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <402697@nixpkgs.nixlore.dev>
References: <402697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402697/commits/e7b96066b7f73e742c1d706a8dbffd90c0d019c9
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/px/pxlib/package.nix | 25 -------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/px/pxlib/package.nix

diff --git a/pkgs/by-name/px/pxlib/package.nix b/pkgs/by-name/px/pxlib/package.nix
deleted file mode 100644
index b0ac6d42e7fe..000000000000
--- a/pkgs/by-name/px/pxlib/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  intltool,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pxlib";
-  version = "0.6.8";
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1yafwz4z5h30hqvk51wpgbjlmq9f2z2znvfim87ydrfrqfjmi6sz";
-  };
-
-  nativeBuildInputs = [ intltool ];
-
-  meta = with lib; {
-    description = "Library to read and write Paradox files";
-    homepage = "https://pxlib.sourceforge.net/";
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    maintainers = [ maintainers.winpat ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4092bcd1c6aa..c4052cd26e28 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1509,6 +1509,7 @@ mapAliases {
   proxmark3-rrg = proxmark3; # Added 2023-07-25
   psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
   pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead: https://github.com/pwndbg/pwndbg"; # Added 2025-02-09
+  pxlib = throw "pxlib has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
   pynac = throw "'pynac' has been removed as it was broken and unmaintained"; # Added 2025-03-18
   pyo3-pack = maturin;
   pypi2nix = throw "pypi2nix has been removed due to being unmaintained";
