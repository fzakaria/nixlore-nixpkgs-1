From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.libqtxdg_3_12: don't apply patches for libqtxdg 4.0
Date: Sat, 12 Oct 2024 02:42:48 +0000
Message-ID: <348029.patch.f3bc624b0b0d@nixpkgs.nixlore.dev>
In-Reply-To: <348029@nixpkgs.nixlore.dev>
References: <348029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348029/commits/f3bc624b0b0db4e8066efc35978f0d4dff9cba81
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/libqtxdg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 58c17ba8d31a..13fd763f7eb1 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     }."${version}";
   };
 
-  patches = [ ./qt68.patch ];
+  patches = lib.optionals (lib.versionAtLeast version "4") [ ./qt68.patch ];
 
   nativeBuildInputs = [
     cmake
