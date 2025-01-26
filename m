From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] moltenvk: add `cctools.libtool` dependency
Date: Sun, 26 Jan 2025 23:52:34 +0000
Message-ID: <377168.patch.c24d068035d4@nixpkgs.nixlore.dev>
In-Reply-To: <377168@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168/commits/c24d068035d4544ecd4c92d29adc36fb21987423
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moltenvk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index d758e2915773..dbc915575c7b 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -13,6 +13,7 @@
   spirv-tools,
   vulkan-headers,
   xcbuildHook,
+  cctools,
   enableStatic ? stdenv.hostPlatform.isStatic,
   # MoltenVK supports using private APIs to implement some Vulkan functionality.
   # Applications that use private APIs can’t be distributed on the App Store,
@@ -37,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
   ];
 
-  nativeBuildInputs = [ xcbuildHook ];
+  nativeBuildInputs = [
+    xcbuildHook
+    cctools.libtool
+  ];
 
   outputs = [
     "out"
