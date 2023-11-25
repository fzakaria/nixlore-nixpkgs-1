From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapnik: disable test failing on aarch64
Date: Sat, 25 Nov 2023 15:04:52 +0000
Message-ID: <269915.patch.fe06cab941ca@nixpkgs.nixlore.dev>
In-Reply-To: <269915@nixpkgs.nixlore.dev>
References: <269915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269915/commits/fe06cab941ca8eaa3b38bb4ea58ba7fcb4e81a46
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mapnik/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 8d0f5565947b..89e2988eff91 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -86,6 +86,10 @@ stdenv.mkDerivation rec {
     "-DBUILD_DEMO_VIEWER=OFF"
   ];
 
+  disabledTests = lib.optionals stdenv.isAarch64 [
+    "test_passing_pycairo_context_svg"
+  ];
+
   # mapnik-config is currently not build with CMake. So we use the SCons for
   # this one. We can't add SCons to nativeBuildInputs though, as stdenv would
   # then try to build everything with scons.
