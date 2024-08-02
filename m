From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] hydrapaper: remove hardcoded /build
Date: Fri, 02 Aug 2024 21:19:23 +0000
Message-ID: <331855.patch.692e4c9207c6@nixpkgs.nixlore.dev>
In-Reply-To: <331855@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855/commits/692e4c9207c60e326722016857ed85eccf9a602e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrapaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
index 313a9ed4b829..ca638091fb3c 100644
--- a/pkgs/by-name/hy/hydrapaper/package.nix
+++ b/pkgs/by-name/hy/hydrapaper/package.nix
@@ -52,8 +52,8 @@ python3Packages.buildPythonApplication rec {
   ];
 
   # wrapGAppsHook4 propogates gtk4 -- which provides gtk4-update-icon-cache instead
-  preInstall = ''
-    substituteInPlace /build/source/meson_post_install.py \
+  postPatch = ''
+    substituteInPlace meson_post_install.py \
       --replace-fail gtk-update-icon-cache gtk4-update-icon-cache
   '';
 
