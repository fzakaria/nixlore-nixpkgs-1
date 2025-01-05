From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homepage-dashboard: remove unneeded dependency on 'git'
Date: Sun, 05 Jan 2025 20:43:35 +0000
Message-ID: <371248.patch.ac8300911978@nixpkgs.nixlore.dev>
In-Reply-To: <371248@nixpkgs.nixlore.dev>
References: <371248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371248/commits/ac83009119788bdd3757f44788dc7f84fb17313b
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch with 'patch' instead.
---
 pkgs/servers/homepage-dashboard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index 00308fa2d8c4..aff2631f740b 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -50,7 +50,7 @@ buildNpmPackage rec {
     patchShebangs .next/standalone/server.js
   '';
 
-  nativeBuildInputs = [ git ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
   buildInputs = [
     nodePackages.node-gyp-build
@@ -79,7 +79,7 @@ buildNpmPackage rec {
     # variable `HOMEPAGE_CACHE_DIR`, which is set by default in the
     # wrapper below.
     pushd $out
-    git apply ${./prerender_cache_path.patch}
+    patch -p1 <${./prerender_cache_path.patch}
     popd
 
     makeWrapper $out/share/homepage/server.js $out/bin/homepage \
