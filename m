From: "Philipp Otterbein" <potterbein@blockstream.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: build as dynamic library if hostPlatform is not static
Date: Tue, 18 Feb 2025 12:16:24 +0000
Message-ID: <383091.patch.e2a363a3e433@nixpkgs.nixlore.dev>
In-Reply-To: <383091@nixpkgs.nixlore.dev>
References: <383091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383091/commits/e2a363a3e433341c71b2c1739345a25334e4308d
X-GitHub-Login: NaN-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 4351d246fdd5..23b9af5f0caa 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   meta = {
     description = "Official C implementation of BLAKE3";
     homepage = "https://github.com/BLAKE3-team/BLAKE3/tree/master/c";
