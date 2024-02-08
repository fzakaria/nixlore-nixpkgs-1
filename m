From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-amber: unstable-2022-04-21 -> 0-unstable-2023-09-02
Date: Thu, 08 Feb 2024 11:19:13 +0000
Message-ID: <287227.patch.fda31cd8aaed@nixpkgs.nixlore.dev>
In-Reply-To: <287227@nixpkgs.nixlore.dev>
References: <287227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287227/commits/fda31cd8aaedb7551cd101736093ca100575348a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build failure against `gcc-13` as
https://hydra.nixos.org/build/247597876:

    [ 88%] Building CXX object src/CMakeFiles/libamber.dir/executor.cc.o
    In file included from /build/source/src/descriptor_set_and_binding_parser.cc:15:
    /build/source/src/descriptor_set_and_binding_parser.h:43:3: error: 'uint32_t' does not name a type
       43 |   uint32_t GetDescriptorSet() const { return descriptor_set_; }
          |   ^~~~~~~~
---
 pkgs/tools/graphics/amber/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
index c6b4a2c22293..b26fb020dbe8 100644
--- a/pkgs/tools/graphics/amber/default.nix
+++ b/pkgs/tools/graphics/amber/default.nix
@@ -6,6 +6,7 @@
 , python3
 , vulkan-headers
 , vulkan-loader
+, unstableGitUpdater
 }:
 let
   glslang = fetchFromGitHub {
@@ -46,13 +47,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "amber";
-  version = "unstable-2022-04-21";
+  version = "0-unstable-2023-09-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = pname;
-    rev = "8b145a6c89dcdb4ec28173339dd176fb7b6f43ed";
-    hash = "sha256-+xFYlUs13khT6r475eJJ+XS875h2sb+YbJ8ZN4MOSAA=";
+    rev = "8e90b2d2f532bcd4a80069e3f37a9698209a21bc";
+    hash = "sha256-LuNCND/NXoNbbTWv7RYQUkq2QXL1qXR27uHwFIz0DXg=";
   };
 
   buildInputs = [
@@ -89,6 +90,8 @@ stdenv.mkDerivation rec {
     install -Dm755 -t $out/bin amber image_diff
   '';
 
+  passthru.updateScript = unstableGitUpdater {};
+
   meta = with lib; {
     description = "Multi-API shader test framework";
     homepage = "https://github.com/google/amber";
