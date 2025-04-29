From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pxview: drop
Date: Tue, 29 Apr 2025 01:07:08 +0000
Message-ID: <402697.patch.1cd76fbdd194@nixpkgs.nixlore.dev>
In-Reply-To: <402697@nixpkgs.nixlore.dev>
References: <402697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402697/commits/1cd76fbdd194fd465ec2f77e96b8a237dc0ba5a6
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/px/pxview/package.nix | 39 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/px/pxview/package.nix

diff --git a/pkgs/by-name/px/pxview/package.nix b/pkgs/by-name/px/pxview/package.nix
deleted file mode 100644
index ea3542adc879..000000000000
--- a/pkgs/by-name/px/pxview/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  perl,
-  perlPackages,
-  pxlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pxview";
-  version = "0.2.5";
-  src = fetchurl {
-    url = "mirror://sourceforge/pxlib/${pname}_${version}.orig.tar.gz";
-    sha256 = "1kpdqs6lvnyj02v9fbz1s427yqhgrxp7zw63rzfgiwd4iqp75139";
-  };
-
-  buildInputs = [
-    pxlib
-    perl
-  ] ++ (with perlPackages; [ libxml_perl ]);
-  nativeBuildInputs = [ pkg-config ];
-
-  configureFlags = [ "--with-pxlib=${pxlib.out}" ];
-
-  # https://sourceforge.net/p/pxlib/bugs/12/
-  LDFLAGS = "-lm";
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    description = "Program to convert Paradox databases";
-    mainProgram = "pxview";
-    homepage = "https://pxlib.sourceforge.net/pxview/";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.winpat ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c4052cd26e28..2c67b0eb3373 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1510,6 +1510,7 @@ mapAliases {
   psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
   pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead: https://github.com/pwndbg/pwndbg"; # Added 2025-02-09
   pxlib = throw "pxlib has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
+  pxview = throw "pxview has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
   pynac = throw "'pynac' has been removed as it was broken and unmaintained"; # Added 2025-03-18
   pyo3-pack = maturin;
   pypi2nix = throw "pypi2nix has been removed due to being unmaintained";
