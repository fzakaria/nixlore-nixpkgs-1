From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/54] zopfli: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:42 +0000
Message-ID: <394444.patch.486aec9c1e85@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/486aec9c1e854bfa85cc74ba0b0f8d217b1ae5ac
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zopfli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/zo/zopfli/package.nix b/pkgs/by-name/zo/zopfli/package.nix
index 903061699dd4..e7091c16281c 100644
--- a/pkgs/by-name/zo/zopfli/package.nix
+++ b/pkgs/by-name/zo/zopfli/package.nix
@@ -29,6 +29,16 @@ stdenv.mkDerivation rec {
     "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
   ];
 
+  # Fix the build with CMake 4.
+  #
+  # See: <https://github.com/google/zopfli/pull/207>
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 2.8.11)' \
+        'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   postInstall = ''
     install -Dm444 -t $out/share/doc/zopfli ../README*
     cp $src/src/zopfli/*.h $dev/include/
