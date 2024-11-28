From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] cinnamon-session: 6.2.1 -> 6.4.0
Date: Thu, 28 Nov 2024 14:18:39 +0000
Message-ID: <359855.patch.e2163b4a7b7e@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855/commits/e2163b4a7b7ed9db81f8bd98853cae583326960f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-session/compare/6.2.1...6.4.0

cinnamon-session-quit.py is patched automatically as soon
as pythonEnv is added to buildInputs.
---
 pkgs/by-name/ci/cinnamon-session/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 790e0cfe6efc..d6c58c0ac8a8 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "cinnamon-session";
-  version = "6.2.1";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    hash = "sha256-mr+QOFogzoloasGt1uK6zH/KHuH+uWYzXAZxPYkW57A=";
+    hash = "sha256-4uTKcmwfEytoAy4CFiOedYJqmPtBFBHk0P1gEGgm6pU=";
   };
 
   patches = [
@@ -88,9 +88,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # patchShebangs requires executable file
-    chmod +x data/meson_install_schemas.py cinnamon-session-quit/cinnamon-session-quit.py
-    patchShebangs --build data/meson_install_schemas.py
-    patchShebangs --host cinnamon-session-quit/cinnamon-session-quit.py
+    chmod +x data/meson_install_schemas.py
+    patchShebangs data/meson_install_schemas.py
   '';
 
   preFixup = ''
