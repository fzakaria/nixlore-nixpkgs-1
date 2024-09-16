From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgui: add pkgsCross.mingwW64 support
Date: Mon, 16 Sep 2024 10:58:32 +0000
Message-ID: <342271.patch.6078e0e1cb65@nixpkgs.nixlore.dev>
In-Reply-To: <342271@nixpkgs.nixlore.dev>
References: <342271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342271/commits/6078e0e1cb65ab044d0b2b9e955a3e3f7fe39912
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glfw3/package.nix            | 2 +-
 pkgs/development/libraries/imgui/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 33b22890387a..6d5146e231c9 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     ./0009-Defer-setting-cursor-position-until-the-cursor-is-lo.patch
   ];
 
-  propagatedBuildInputs = [ libGL ];
+  propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isWindows) [ libGL ];
 
   nativeBuildInputs = [ cmake extra-cmake-modules ]
     ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ]
diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index 4e92375197d3..1b33c1c74f2d 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -14,6 +14,9 @@
   vulkan-headers,
   vulkan-loader,
 
+  # NOTE: Not coming from vcpkg
+  IMGUI_LINK_GLVND ? !stdenv.hostPlatform.isWindows && (IMGUI_BUILD_OPENGL2_BINDING || IMGUI_BUILD_OPENGL3_BINDING),
+
   # The intent is to mirror vcpkg's flags[^1],
   # but we only actually support Linux and glfw3 until someone contributes the rest
   # [^1]: https://github.com/microsoft/vcpkg/blob/095ee06e7f60dceef7d713e3f8b1c2eb10d650d7/ports/imgui/CMakeLists.txt#L33-L108
@@ -84,7 +87,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs =
-    lib.optionals (IMGUI_BUILD_OPENGL2_BINDING || IMGUI_BUILD_OPENGL3_BINDING) [ libGL ]
+    lib.optionals IMGUI_LINK_GLVND [ libGL ]
     ++ lib.optionals IMGUI_BUILD_GLFW_BINDING [ glfw ]
     ++ lib.optionals IMGUI_BUILD_SDL2_BINDING [ SDL2 ]
     ++ lib.optionals IMGUI_BUILD_VULKAN_BINDING [
