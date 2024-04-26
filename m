From: "Carlos Vaz" <carlos@carjorvaz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyglet: fix ffmpeg dependency
Date: Fri, 26 Apr 2024 18:09:43 +0000
Message-ID: <307023.patch.9a6ef9d6316f@nixpkgs.nixlore.dev>
In-Reply-To: <307023@nixpkgs.nixlore.dev>
References: <307023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307023/commits/9a6ef9d6316f08ac20d8ae19ac1e4c83f2429f87
X-GitHub-Login: carjorvaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 62c8598f5918..21ecabb0ff86 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
             elif name == 'freetype':
                 path = '${freetype}/lib/libfreetype${ext}'
             elif name[0:2] == 'av' or name[0:2] == 'sw':
-                path = '${ffmpeg-full}/lib/lib' + name + '${ext}'
+                path = '${lib.getLib ffmpeg-full}/lib/lib' + name + '${ext}'
             elif name == 'openal':
                 path = '${openal}/lib/libopenal${ext}'
             elif name == 'pulse':
