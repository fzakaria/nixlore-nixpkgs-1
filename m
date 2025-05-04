From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hmat-oss: fix build on darwin
Date: Sun, 04 May 2025 13:59:36 +0000
Message-ID: <404123.patch.26f4a5102f0e@nixpkgs.nixlore.dev>
In-Reply-To: <404123@nixpkgs.nixlore.dev>
References: <404123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404123/commits/26f4a5102f0e774d2ba74083981d61800f63fb37
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmat-oss/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
index f9b9e5e36a09..e5cf694daa7f 100644
--- a/pkgs/by-name/hm/hmat-oss/package.nix
+++ b/pkgs/by-name/hm/hmat-oss/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   blas,
   lapack,
 }:
@@ -22,7 +23,14 @@ stdenv.mkDerivation rec {
     "-DHMAT_GIT_VERSION=OFF"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      pkg-config # used to find the LAPACK
+    ];
+
   buildInputs = [
     blas
     lapack
