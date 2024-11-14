From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtk3, gtk4: pass option to enable and disable wayland support to Meson
Date: Thu, 14 Nov 2024 15:56:35 +0000
Message-ID: <355930.patch.a0067588e834@nixpkgs.nixlore.dev>
In-Reply-To: <355930@nixpkgs.nixlore.dev>
References: <355930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355930/commits/a0067588e83499f1fe6954a09a19cacfcec3b511
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 1 +
 pkgs/development/libraries/gtk/4.x.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index d58d95f2a285..24638ead9154 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -168,6 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
     "-Dx11_backend=${lib.boolToString x11Support}"
     "-Dquartz_backend=${lib.boolToString (stdenv.hostPlatform.isDarwin && !x11Support)}"
+    "-Dwayland_backend=${lib.boolToString waylandSupport}"
     "-Dintrospection=${lib.boolToString withIntrospection}"
   ];
 
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index df52089f63e3..a625a6829aee 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -177,6 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "broadway-backend" broadwaySupport)
     (lib.mesonEnable "vulkan" vulkanSupport)
     (lib.mesonEnable "print-cups" cupsSupport)
+    (lib.mesonBool "wayland-backend" waylandSupport)
     (lib.mesonBool "x11-backend" x11Support)
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64) [
     "-Dmedia-gstreamer=disabled" # requires gstreamer-gl
