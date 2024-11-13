From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: Add nvidia_egl_fence_wait.patch
Date: Wed, 13 Nov 2024 18:35:36 +0000
Message-ID: <355728.patch.e681cdec02d4@nixpkgs.nixlore.dev>
In-Reply-To: <355728@nixpkgs.nixlore.dev>
References: <355728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355728/commits/e681cdec02d4ab3a42d8ef4d3aba9d37125ece09
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/monado/nvidia_egl_fence_wait.patch      | 18 ++++++++++++++++++
 pkgs/by-name/mo/monado/package.nix             |  5 +++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/mo/monado/nvidia_egl_fence_wait.patch

diff --git a/pkgs/by-name/mo/monado/nvidia_egl_fence_wait.patch b/pkgs/by-name/mo/monado/nvidia_egl_fence_wait.patch
new file mode 100644
index 000000000000..34b717417bb6
--- /dev/null
+++ b/pkgs/by-name/mo/monado/nvidia_egl_fence_wait.patch
@@ -0,0 +1,18 @@
+diff --git a/src/xrt/compositor/client/comp_egl_client.c b/src/xrt/compositor/client/comp_egl_client.c
+index 45b7d4e8..e507b644 100644
+--- a/src/xrt/compositor/client/comp_egl_client.c
++++ b/src/xrt/compositor/client/comp_egl_client.c
+@@ -365,11 +365,11 @@ get_client_gl_functions(client_gl_swapchain_create_func_t *out_sc_create_func,
+ 	 * generic synchronization mechanism is implemented.
+ 	 */
+ 	if (GLAD_EGL_ANDROID_native_fence_sync) {
+-		insert_fence_func = client_egl_insert_fence;
++		insert_fence_func = NULL;
+ 	}
+ 
+ 	*out_sc_create_func = sc_create_func;
+-	*out_insert_fence = insert_fence_func;
++	*out_insert_fence = NULL;
+ 
+ 	return XRT_SUCCESS;
+ }
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index f65a83c3d601..b72fc179ce61 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lFy0VvaLD4Oyu2TZJnaIWjuaJUZjGGDJS0VsRfIUpcc=";
   };
 
+  # There's a bug with the NVIDIA EGL driver. This patch works around it.
+  patches = (lib.optional enableCuda [
+    ./nvidia_egl_fence_wait.patch
+  ]);
+
   nativeBuildInputs = [
     cmake
     doxygen
