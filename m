From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/libtsm: bump version to latest
Date: Thu, 20 Feb 2025 11:37:45 +0000
Message-ID: <383631.patch.5cf107a7219a@nixpkgs.nixlore.dev>
In-Reply-To: <383631@nixpkgs.nixlore.dev>
References: <383631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383631/commits/5cf107a7219ab9374645a4bb479198b5e75bb1fa
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtsm/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
index 9de5e44acad6..c67ff95e8034 100644
--- a/pkgs/by-name/li/libtsm/package.nix
+++ b/pkgs/by-name/li/libtsm/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libtsm";
-  version = "4.0.2";
+  version = "4.0.2-unstable-2023-12-24";
 
   src = fetchFromGitHub {
     owner = "Aetf";
     repo = "libtsm";
-    rev = "v${version}";
-    sha256 = "sha256-BYMRPjGRVSnYzkdbxypkuE0YkeVLPJ32iGZ1b0R6wto=";
+    rev = "69922bde02c7af83b4d48a414cc6036af7388626";
+    sha256 = "sha256-Rug3OWSbbiIivItULPNNptClIZ/PrXdQeUypAAxrUY8=";
   };
 
   buildInputs = [ libxkbcommon ];
@@ -25,13 +25,6 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  # https://github.com/Aetf/libtsm/issues/20
-  postPatch = ''
-    substituteInPlace etc/libtsm.pc.in \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-  '';
-
   meta = with lib; {
     description = "Terminal-emulator State Machine";
     homepage = "https://www.freedesktop.org/wiki/Software/kmscon/libtsm/";
