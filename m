From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] dxvk_3: build ARM64X DLLs on arm64ec-windows
Date: Wed, 09 Dec 2026 18:41:39 +0000
Message-ID: <599963.patch.a889d94d2e1b@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/a889d94d2e1b5573237d2b94b797ba0831d7e980
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxvk_3/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_3/package.nix b/pkgs/by-name/dx/dxvk_3/package.nix
index 586809ab3169..1fce36689ebd 100644
--- a/pkgs/by-name/dx/dxvk_3/package.nix
+++ b/pkgs/by-name/dx/dxvk_3/package.nix
@@ -95,16 +95,27 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p include/spirv/include include/vulkan/include
   '';
 
-  mesonFlags = lib.optionals (!hostPlatform.isWindows) [
-    (lib.mesonEnable "native_glfw" glfwSupport)
-    (lib.mesonEnable "native_sdl2" sdl2Support)
-    (lib.mesonEnable "native_sdl3" sdl3Support)
-  ];
+  mesonFlags =
+    lib.optionals (!hostPlatform.isWindows) [
+      (lib.mesonEnable "native_glfw" glfwSupport)
+      (lib.mesonEnable "native_sdl2" sdl2Support)
+      (lib.mesonEnable "native_sdl3" sdl3Support)
+    ]
+    # Build DXVK for ARM64X to support both native ARM64 and emulated x86_64 applications.
+    ++ lib.optionals (hostPlatform.isWindows && hostPlatform.isEC) [
+      (lib.mesonOption "c_args" "-marm64x")
+      (lib.mesonOption "cpp_args" "-marm64x")
+      (lib.mesonOption "c_link_args" "-marm64x")
+      (lib.mesonOption "cpp_link_args" "-marm64x")
+    ];
 
   mesonBuildType = "release";
 
   doCheck = true;
 
+  # Stripping breaks ARM64X binaries.
+  dontStrip = hostPlatform.isEC;
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
     allowedVersions = "^3\\.";
