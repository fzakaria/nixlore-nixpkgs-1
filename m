From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] deepin.gio-qt: 0.0.12 -> 0.0.14
Date: Fri, 26 Jul 2024 14:23:22 +0000
Message-ID: <330182.patch.03f5c8cf8049@nixpkgs.nixlore.dev>
In-Reply-To: <330182@nixpkgs.nixlore.dev>
References: <330182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330182/commits/03f5c8cf804998bbb8f61a30b62c117d87bd0784
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/library/gio-qt/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/library/gio-qt/default.nix b/pkgs/desktops/deepin/library/gio-qt/default.nix
index c2ee51aaade5..f761444ea18d 100644
--- a/pkgs/desktops/deepin/library/gio-qt/default.nix
+++ b/pkgs/desktops/deepin/library/gio-qt/default.nix
@@ -13,15 +13,22 @@
 
 stdenv.mkDerivation rec {
   pname = "gio-qt";
-  version = "0.0.12";
+  version = "0.0.14";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-/wLaVR31T+EcT6D5Cw0QIjZasioPWC74KNmt1tckwXk=";
+    hash = "sha256-qDkkLqGsrw+otUy3/iZJJZ2RtpNYPGc/wktdVpw2weg=";
   };
 
+  # Upstream compiles both qt5 and qt6 versions, which is not possible in nixpkgs
+  # because of the conflict between qt5 hooks and qt6 hooks
+  postPatch = ''
+    substituteInPlace {gio-qt,qgio-tools}/CMakeLists.txt \
+      --replace "include(qt6.cmake)" " "
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
