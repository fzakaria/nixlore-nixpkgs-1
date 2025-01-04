From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benzene: fix build
Date: Sat, 04 Jan 2025 20:15:05 +0000
Message-ID: <370958.patch.6dd890903f12@nixpkgs.nixlore.dev>
In-Reply-To: <370958@nixpkgs.nixlore.dev>
References: <370958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370958/commits/6dd890903f122d8c1b4a8d364a58de7ecab371a8
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benzene/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/be/benzene/package.nix b/pkgs/by-name/be/benzene/package.nix
index db669662e2d0..cb60bc009a4c 100644
--- a/pkgs/by-name/be/benzene/package.nix
+++ b/pkgs/by-name/be/benzene/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
+    # Fixes for boost v1.85.0+
+    # https://github.com/cgao3/benzene-vanilla-cmake/issues/18
+    substituteInPlace src/util/Misc.cpp \
+      --replace-fail '.branch_path()' '.parent_path()' \
+      --replace-fail '.normalize()' '.lexically_normal()'
+
     substituteInPlace CMakeLists.txt \
       --replace-fail '-DABS_TOP_SRCDIR="''${top_srcdir}"' '-DABS_TOP_SRCDIR="$ENV{out}"' \
       --replace-fail '-DDATADIR="''${pkgdatadir}"' '-DDATADIR="$ENV{out}/share"'
