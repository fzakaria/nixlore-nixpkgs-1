From: "Piecuu" <piecuu@noreply.git.piecuu.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glfw3-minecraft: Fix startup crash on Forge 1.20.1 (Ignore window icon error)
Date: Sat, 01 Feb 2025 13:18:50 +0000
Message-ID: <378543.patch.97e374742ecc@nixpkgs.nixlore.dev>
In-Reply-To: <378543@nixpkgs.nixlore.dev>
References: <378543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378543/commits/97e374742ecc9ee877a9d558402602677f7314a4
X-GitHub-Login: Piecuuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0010-Avoid-window-icon-error-wayland.patch | 24 +++++++++++++++++++
 pkgs/by-name/gl/glfw3/package.nix             |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/gl/glfw3/0010-Avoid-window-icon-error-wayland.patch

diff --git a/pkgs/by-name/gl/glfw3/0010-Avoid-window-icon-error-wayland.patch b/pkgs/by-name/gl/glfw3/0010-Avoid-window-icon-error-wayland.patch
new file mode 100644
index 000000000000..e35772260835
--- /dev/null
+++ b/pkgs/by-name/gl/glfw3/0010-Avoid-window-icon-error-wayland.patch
@@ -0,0 +1,24 @@
+From 5761eccda29777719d919eb0462a6f7d3cc32b36 Mon Sep 17 00:00:00 2001
+From: FayBoy <ahmadyasinfikri@gmail.com>
+Date: Thu, 7 Mar 2024 03:05:59 +0700
+Subject: [PATCH] Avoid error on startup
+
+This is an exclusive fix for older version of Minecraft that is using LWJGL3.
+
+diff --git a/src/wl_window.c b/src/wl_window.c
+index 58382a48..c0a31237 100644
+--- a/src/wl_window.c
++++ b/src/wl_window.c
+@@ -2234,8 +2234,8 @@ void _glfwSetWindowTitleWayland(_GLFWwindow* window, const char* title)
+ void _glfwSetWindowIconWayland(_GLFWwindow* window,
+                                int count, const GLFWimage* images)
+ {
+-    _glfwInputError(GLFW_FEATURE_UNAVAILABLE,
+-                    "Wayland: The platform does not support setting the window icon");
++    fprintf(stderr,
++            "[GLFW] Wayland: The platform does not support setting the window icon\n");
+ }
+ 
+ void _glfwGetWindowPosWayland(_GLFWwindow* window, int* xpos, int* ypos)
+-- 
+2.44.0
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index fa740ddbaccf..7ebdef413145 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation {
     ]
     ++ lib.optionals withMinecraftPatch [
       ./0009-Defer-setting-cursor-position-until-the-cursor-is-lo.patch
+      ./0010-Avoid-window-icon-error-wayland.patch
     ];
 
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isWindows) [ libGL ];
