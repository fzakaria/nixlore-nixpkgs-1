From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-ndi: fix deprecation errors
Date: Thu, 05 Dec 2024 06:32:24 +0000
Message-ID: <361971.patch.c1b848a870cc@nixpkgs.nixlore.dev>
In-Reply-To: <361971@nixpkgs.nixlore.dev>
References: <361971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361971/commits/c1b848a870cc11377a1f5ebb8df882327a46cea4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated functions `void QDateTime::setTimeSpec(Qt::TimeSpec)` and `void QCheckBox::stateChanged(int)` errors disabled.

(cherry picked from commit 1538a54cb06a25c296bda62c7b7e134ff2fccd79)
---
 pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
index f58d81e9b706..155a9d641d58 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DENABLE_QT=ON" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
+
   dontWrapQtApps = true;
 
   meta = with lib; {
