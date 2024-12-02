From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6.qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 10:40:04 +0000
Message-ID: <361047.patch.c2d0cf4975e4@nixpkgs.nixlore.dev>
In-Reply-To: <361047@nixpkgs.nixlore.dev>
References: <361047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361047/commits/c2d0cf4975e48b0b6c53bd3f3351a4e92e4fddff
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index aab08733bbf1..925a94ba6742 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -14,9 +14,9 @@ qtModule {
   # wayland-scanner needs to be propagated as both build
   # (for the wayland-scanner binary) and host (for the
   # actual wayland.xml protocol definition)
-  propagatedBuildInputs = [ qtbase qtdeclarative wayland-scanner ];
+  propagatedBuildInputs = [ qtbase qtdeclarative wayland wayland-scanner ];
   propagatedNativeBuildInputs = [ wayland wayland-scanner ];
-  buildInputs = [ wayland libdrm ];
+  buildInputs = [ libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
   patches = [
