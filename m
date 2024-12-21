From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gegl: fix cross compilation
Date: Sat, 21 Dec 2024 16:41:21 +0000
Message-ID: <367157.patch.33c2778f3b51@nixpkgs.nixlore.dev>
In-Reply-To: <367157@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157/commits/33c2778f3b513ed63fdf0baed4d89d248f8048ba
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gegl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index b81cbf65263a..4a5fd4058cc4 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -118,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     chmod +x tests/opencl/opencl_test.sh
     patchShebangs tests/ff-load-save/tests_ff_load_save.sh tests/opencl/opencl_test.sh tools/xml_insert.sh
+
+    substituteInPlace meson.build \
+      --replace-fail "dependency('vapigen'," "find_program('vapigen', native: true,"
   '';
 
   postFixup = ''
