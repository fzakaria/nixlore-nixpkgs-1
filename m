From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] windows.mingw_w64: fix building on arm
Date: Fri, 16 Aug 2024 09:09:06 +0000
Message-ID: <335067.patch.b57c78d02648@nixpkgs.nixlore.dev>
In-Reply-To: <335067@nixpkgs.nixlore.dev>
References: <335067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335067/commits/b57c78d02648f82bb3ff3ba69ae277a9c4ab5036
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 2d335af051cf..d8103d7b8d37 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation {
     (lib.enableFeature true "idl")
     (lib.enableFeature true "secure-api")
     (lib.withFeatureAs true "default-msvcrt" crt)
+
+    # Including other architectures causes errors with invalid asm
+    (lib.enableFeature stdenv.hostPlatform.isi686 "lib32")
+    (lib.enableFeature stdenv.hostPlatform.isx86_64 "lib64")
+    (lib.enableFeature stdenv.hostPlatform.isAarch64 "libarm64")
   ];
 
   enableParallelBuilding = true;
