From: "bobby3605" <sonic921150@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslang: build shared libraries shared libraries are required for some of the c++ api classes such as TShader
Date: Tue, 17 Sep 2024 05:47:51 +0000
Message-ID: <342459.patch.c3948c21ef00@nixpkgs.nixlore.dev>
In-Reply-To: <342459@nixpkgs.nixlore.dev>
References: <342459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342459/commits/c3948c21ef00fbf8ef02f3c2922e84ba72e8a62b
X-GitHub-Login: bobby3605
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/glslang/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
index 9d67dde87c2d..5c39c5d5c1f0 100644
--- a/pkgs/development/compilers/glslang/default.nix
+++ b/pkgs/development/compilers/glslang/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake python3 bison jq ];
 
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+
   postPatch = ''
     cp --no-preserve=mode -r "${spirv-tools.src}" External/spirv-tools
     ln -s "${spirv-headers.src}" External/spirv-tools/external/spirv-headers
