From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rrdtool: add patch to fix darwin build
Date: Mon, 29 Jul 2024 22:43:21 +0000
Message-ID: <330953.patch.edadd2327871@nixpkgs.nixlore.dev>
In-Reply-To: <330953@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953/commits/edadd232787174942206758cde66332a89f205f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rrdtool/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/rrdtool/default.nix b/pkgs/tools/misc/rrdtool/default.nix
index a96a74fedd92..48af0a0c062b 100644
--- a/pkgs/tools/misc/rrdtool/default.nix
+++ b/pkgs/tools/misc/rrdtool/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , gettext
 , perl
@@ -24,6 +25,12 @@ perl.pkgs.toPerlModule (stdenv.mkDerivation rec {
     hash = "sha256-CPbSu1mosNlfj2nqiNVH14a5C5njkfvJM8ix3X3aP8E=";
   };
 
+  # Fix darwin build
+  patches = lib.optional stdenv.isDarwin (fetchpatch {
+    url = "https://github.com/oetiker/rrdtool-1.x/pull/1262.patch";
+    hash = "sha256-aP0rmDlILn6VC8Tg7HpRXbxL9+KD/PRTbXnbQ7HgPEg=";
+  });
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
