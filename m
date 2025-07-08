From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] deepin.dtk6gui: fix missing #include
Date: Tue, 08 Jul 2025 10:17:06 +0000
Message-ID: <423448.patch.bc8319c4d1dd@nixpkgs.nixlore.dev>
In-Reply-To: <423448@nixpkgs.nixlore.dev>
References: <423448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423448/commits/bc8319c4d1ddb1c694340a59aadbd38f4b2dc677
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens probably after qt6: 6.9.0 -> 6.9.1,
though I've only confirmed the issue on 25.05 so far:
https://hydra.nixos.org/build/301582029/nixlog/1/tail

(cherry picked from commit 8f8a9bbeb72509bef2cd9f3a0f717644706f6baa)
---
 pkgs/desktops/deepin/library/dtk6gui/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/deepin/library/dtk6gui/default.nix b/pkgs/desktops/deepin/library/dtk6gui/default.nix
index 3dcdbe931e97..e66063f416b5 100644
--- a/pkgs/desktops/deepin/library/dtk6gui/default.nix
+++ b/pkgs/desktops/deepin/library/dtk6gui/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/util/dsvgrenderer.cpp \
       --replace-fail 'QLibrary("rsvg-2", "2")' 'QLibrary("${lib.getLib librsvg}/lib/librsvg-2.so")'
+    sed '1i#include <pwd.h>' \
+      -i 'src/kernel/dguiapplicationhelper.cpp'
   '';
 
   nativeBuildInputs = [
