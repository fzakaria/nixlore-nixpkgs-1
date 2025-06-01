From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplacebo: revert `mpv`-breaking change
Date: Sun, 01 Jun 2025 09:39:46 +0000
Message-ID: <412889.patch.8d6042b1b48a@nixpkgs.nixlore.dev>
In-Reply-To: <412889@nixpkgs.nixlore.dev>
References: <412889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412889/commits/8d6042b1b48a5b643495563e7ea482acdbacfa77
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `mpv` fails to output any video with
errors like:

    $ nix run -f. mpv /tmp/img.jpg
    ...
    [vo/gpu/libplacebo] vk_compile_glsl(gpu, tmp, GLSL_SHADER_VERTEX, params->vertex_shader, &vert): VK_ERROR_INITIALIZATION_FAILED (../src/vulkan/gpu_pass.c:460)

Let's revert it for now until upstream provides more details.
---
 pkgs/by-name/li/libplacebo/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index b959f62574b9..23fd2f5878c3 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -31,6 +32,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-ccoEFpp6tOFdrfMyE0JNKKMAdN4Q95tP7j7vzUj+lSQ=";
   };
 
+  patches = [
+    # Breaks mpv vulkan shaders:
+    #   https://code.videolan.org/videolan/libplacebo/-/issues/335
+    (fetchpatch {
+      name = "fix-shaders.patch";
+      url = "https://github.com/haasn/libplacebo/commit/4c6d99edee23284f93b07f0f045cd660327465eb.patch";
+      revert = true;
+      hash = "sha256-zoCgd9POlhFTEOzQmSHFZmJXgO8Zg/f9LtSTSQq5nUA=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
