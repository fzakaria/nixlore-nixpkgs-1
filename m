From: "bobby3605" <sonic921150@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslang: build shared libraries shared libraries are required for some of the c++ api classes such as TShader
Date: Sat, 21 Sep 2024 07:16:52 +0000
Message-ID: <343442.patch.7e3418fdbdc7@nixpkgs.nixlore.dev>
In-Reply-To: <343442@nixpkgs.nixlore.dev>
References: <343442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343442/commits/7e3418fdbdc707591541b87934eb5bababcffd0d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3948c21ef00fbf8ef02f3c2922e84ba72e8a62b)
---
 pkgs/development/compilers/glslang/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
index 91dfb296318c..e61c4f604644 100644
--- a/pkgs/development/compilers/glslang/default.nix
+++ b/pkgs/development/compilers/glslang/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake python3 bison jq ];
 
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+
   postPatch = ''
     cp --no-preserve=mode -r "${spirv-tools.src}" External/spirv-tools
     ln -s "${spirv-headers.src}" External/spirv-tools/external/spirv-headers
