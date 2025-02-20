From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] openvscode-server: remove verbosity
Date: Thu, 20 Feb 2025 13:08:40 +0000
Message-ID: <383648.patch.5a41eefcca37@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/5a41eefcca375c216fe07cb5bad87dec25499888
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 521c1679c780..0542e6fcbca9 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
         npm config set cafile ${cacert}/etc/ssl/certs/ca-bundle.crt
         for p in $(find -name package.json -exec dirname {} \;)
         do (
-          set -x
           cd $p
           if [ -e node_modules ]
           then
@@ -72,8 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
           fi
           mkdir node_modules
           if [ -e package-lock.json ]
-          then npm ci --ignore-scripts --log-level=verbose
-          else npm i --ignore-scripts --log-level=verbose
+          then npm ci --ignore-scripts
+          else npm i --ignore-scripts
           fi
           mkdir -p $out/$p
           cp -r node_modules $out/$p/
