From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] qt6.qtwayland: drop outdated patches
Date: Tue, 28 Nov 2023 13:26:39 +0000
Message-ID: <270636.patch.19eeddba0b6e@nixpkgs.nixlore.dev>
In-Reply-To: <270636@nixpkgs.nixlore.dev>
References: <270636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270636/commits/19eeddba0b6e3086a487e7b4065750e0e0bc0b7e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b30aa72d57572f44e960856af3bafe854fddb13a)
---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index e07790edad6e..de13977304e2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -13,12 +13,6 @@ qtModule {
   buildInputs = [ wayland libdrm ];
   nativeBuildInputs = [ pkg-config ];
   patches = [
-    # Fix a freezing bug with fcitx5.
-    # https://codereview.qt-project.org/c/qt/qtwayland/+/517601
-    (fetchpatch {
-      url = "https://code.qt.io/cgit/qt/qtwayland.git/patch/?id=6fe83f6076423068b652fa4fcb0b5adbd297f2a8";
-      hash = "sha256-TlZozKezpYm90B9qFP9qv76asRdIt+5bq9E3GcmFiDc=";
-    })
     # Fix potential crash issues when some submenus are expanded
     # https://codereview.qt-project.org/c/qt/qtwayland/+/519344/
     (fetchpatch {
