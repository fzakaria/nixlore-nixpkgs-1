From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] deepin.dde-application-manager: use wrapQtAppsNoGuiHook to avoid propagating qtwayland
Date: Wed, 30 Oct 2024 17:07:57 +0000
Message-ID: <352419.patch.a2d3be9d042e@nixpkgs.nixlore.dev>
In-Reply-To: <352419@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419/commits/a2d3be9d042eecca5eb45a40cf148c62613dcee9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eclairevoyant <contactmeongithubinstead@proton.me>
---
 pkgs/desktops/deepin/core/dde-application-manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/deepin/core/dde-application-manager/default.nix b/pkgs/desktops/deepin/core/dde-application-manager/default.nix
index 73b412d7e6da..d265cfdc6c06 100644
--- a/pkgs/desktops/deepin/core/dde-application-manager/default.nix
+++ b/pkgs/desktops/deepin/core/dde-application-manager/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt6Packages.wrapQtAppsHook
+    qt6Packages.wrapQtAppsNoGuiHook
   ];
 
   buildInputs = [
