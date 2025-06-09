From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] spral: add missing pkg-config
Date: Mon, 09 Jun 2025 09:50:22 +0000
Message-ID: <415247.patch.f8513f7e1ed8@nixpkgs.nixlore.dev>
In-Reply-To: <415247@nixpkgs.nixlore.dev>
References: <415247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415247/commits/f8513f7e1ed8c9bff284bbce1a77def751752541
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to fix detections on darwin:
```
Did not find pkg-config by name 'pkg-config'
Found pkg-config: NO
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency blas found: NO (tried pkgconfig, framework and cmake)
Library blas found: YES
Run-time dependency lapack found: NO (tried pkgconfig, framework and cmake)
```
---
 pkgs/by-name/sp/spral/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spral/package.nix b/pkgs/by-name/sp/spral/package.nix
index c86ae4197b4f..8ee9d41c0608 100644
--- a/pkgs/by-name/sp/spral/package.nix
+++ b/pkgs/by-name/sp/spral/package.nix
@@ -10,6 +10,7 @@
   gfortran,
   meson,
   ninja,
+  pkg-config,
 
   # buildInputs
   blas,
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
     meson
     ninja
+    pkg-config
   ];
 
   buildInputs = [
