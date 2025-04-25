From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gz-utils: use nixpkgs' CLI11 instead of the vendored one
Date: Fri, 25 Apr 2025 15:26:29 +0000
Message-ID: <401787.patch.7a99f21037b5@nixpkgs.nixlore.dev>
In-Reply-To: <401787@nixpkgs.nixlore.dev>
References: <401787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401787/commits/7a99f21037b593f4a2dea9c4b0088c1e987af068
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index b62a2f6e16d4..a0ea9a3818e6 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -8,6 +8,7 @@
   gz-cmake,
 
   # buildInputs
+  cli11,
   spdlog,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,17 @@ stdenv.mkDerivation (finalAttrs: {
     gz-cmake
   ];
 
-  buildInputs = [ spdlog ];
+  buildInputs = [
+    cli11
+    spdlog
+  ];
+
+  # Indicate to CMake that we are not using the vendored CLI11 library.
+  # The integration tests make (unintentional?) unconditional usage of the vendored
+  # CLI11 library, so we can't remove that.
+  cmakeFlags = [
+    (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)
+  ];
 
   meta = {
     description = "General purpose utility classes and functions for the Gazebo libraries";
