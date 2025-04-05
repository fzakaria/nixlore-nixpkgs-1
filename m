From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: 1.1.0 -> 1.1.1
Date: Sat, 05 Apr 2025 05:21:02 +0000
Message-ID: <396207.patch.57e3ec49bf0a@nixpkgs.nixlore.dev>
In-Reply-To: <396207@nixpkgs.nixlore.dev>
References: <396207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396207/commits/57e3ec49bf0adf40d1830a50d149a176314ad11e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/virgl/virglrenderer/-/releases/virglrenderer-1.1.1
---
 pkgs/by-name/vi/virglrenderer/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index f949538cff57..f6e57ea1d598 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation rec {
   pname = "virglrenderer";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/virgl/virglrenderer/-/archive/${version}/virglrenderer-${version}.tar.bz2";
-    hash = "sha256-XGgKst7ENLKCUv0jU/HiEtTYe+7b9sHnSufj0PZVsb0=";
+    hash = "sha256-D+SJqBL76z1nGBmcJ7Dzb41RvFxU2Ak6rVOwDRB94rM=";
   };
 
   separateDebugInfo = true;
@@ -51,7 +51,9 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3
+    (python3.withPackages (ps: [
+      ps.pyyaml
+    ]))
   ];
 
   mesonFlags =
