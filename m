From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendht: Remove pkg-config workaround
Date: Sun, 25 May 2025 19:25:18 +0000
Message-ID: <410900.patch.9e95956f7202@nixpkgs.nixlore.dev>
In-Reply-To: <410900@nixpkgs.nixlore.dev>
References: <410900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410900/commits/9e95956f7202db326c506177b8271db9823dcd83
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for <https://github.com/savoirfairelinux/opendht/issues/612>
has shipped in version 2.5.5 in April 2023.
---
 pkgs/by-name/op/opendht/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
index cecc8ee47b0b..dbb9e8f72e12 100644
--- a/pkgs/by-name/op/opendht/package.nix
+++ b/pkgs/by-name/op/opendht/package.nix
@@ -61,13 +61,6 @@ stdenv.mkDerivation {
       "-DOPENDHT_PUSH_NOTIFICATIONS=ON"
     ];
 
-  # https://github.com/savoirfairelinux/opendht/issues/612
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace '\$'{exec_prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
-      --replace '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
-  '';
-
   outputs = [
     "out"
     "lib"
