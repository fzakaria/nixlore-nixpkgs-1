From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pocl: use LLC_HOST_CPU x86-64 for x86_64 platform
Date: Wed, 30 Apr 2025 15:39:43 +0000
Message-ID: <403091.patch.88f7e48f4aa1@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091/commits/88f7e48f4aa1499b80a872644fdb6c039299b96d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 4075762f19e5..100b5a5a617c 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -68,9 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "CLANG" "${clangWrapped}/bin/clang")
       (lib.cmakeFeature "CLANGXX" "${clangWrapped}/bin/clang++")
     ]
-    # Only x86_64 supports "distro" which allows runtime detection of SSE/AVX
     ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-      (lib.cmakeFeature "KERNELLIB_HOST_CPU_VARIANTS" "distro")
+      (lib.cmakeFeature "LLC_HOST_CPU" "x86-64")
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
       (lib.cmakeFeature "LLC_HOST_CPU" "generic")
