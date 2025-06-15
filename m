From: "quinneden" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libkrun-efi: init at 1.13.0
Date: Sun, 15 Jun 2025 05:07:27 +0000
Message-ID: <416870.patch.c9d5432f9106@nixpkgs.nixlore.dev>
In-Reply-To: <416870@nixpkgs.nixlore.dev>
References: <416870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416870/commits/c9d5432f91063ca98820271e1a1da55c23a7275a
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun-efi/package.nix       | 86 +++++++++++++++++++
 .../li/libkrun-efi/virglrenderer-override.nix | 20 +++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/li/libkrun-efi/package.nix
 create mode 100644 pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix

diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
new file mode 100644
index 000000000000..73986fefc89a
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-efi/package.nix
@@ -0,0 +1,86 @@
+{
+  cargo,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  libepoxy,
+  moltenvk,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  rutabaga_gfx,
+  stdenv,
+  virglrenderer,
+  vulkan-headers,
+  withGpu ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libkrun-efi";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "libkrun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iFPJnv86wb0hU4QngdCCXP9cOpspDNVM8yFgS0XMdqg=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-lDyY7InY3cUnbMg0Gw2oUL/xZOMCJD0tp1/Q9UdENR0=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    pkg-config
+    rustc
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    libepoxy
+    rutabaga_gfx
+    (virglrenderer.overrideAttrs {
+      version = "0.10.4d";
+      src = fetchurl {
+        url = "https://gitlab.freedesktop.org/slp/virglrenderer/-/archive/0.10.4d-krunkit/virglrenderer-0.10.4d-krunkit.tar.bz2";
+        hash = "sha256-M/buj97QUeY6CYeW0VICD5F6FBPi9ATPGHpNA48xL3o=";
+      };
+      buildInputs = [
+        libepoxy
+        moltenvk.dev
+        vulkan-headers
+      ];
+      mesonFlags = [
+        (lib.mesonBool "venus" true)
+        (lib.mesonBool "render-server" false)
+        (lib.mesonEnable "drm" false)
+      ];
+    })
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "EFI=1"
+  ] ++ lib.optional withGpu "GPU=1";
+
+  postInstall = ''
+    mkdir -p $dev/lib
+    mv $out/lib/pkgconfig $dev/lib
+    mv $out/include $dev
+  '';
+
+  meta = with lib; {
+    description = "EFI variant of Libkrun, a dynamic library providing Virtualization-based process isolation capabilities";
+    homepage = "https://github.com/containers/libkrun";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ quinneden ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix b/pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix
new file mode 100644
index 000000000000..ad8a33fa2e6a
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-efi/virglrenderer-override.nix
@@ -0,0 +1,20 @@
+final: prev:
+prev.virglrenderer.overrideAttrs (oldAttrs: {
+  version = "0.10.4d";
+  src = prev.fetchurl {
+    url = "https://gitlab.freedesktop.org/slp/virglrenderer/-/archive/${oldAttrs.version}-krunkit/virglrenderer-${oldAttrs.version}-krunkit.tar.bz2";
+    hash = "sha256-M/buj97QUeY6CYeW0VICD5F6FBPi9ATPGHpNA48xL3o=";
+  };
+
+  buildInputs = with prev; [
+    libepoxy
+    moltenvk.dev
+    vulkan-headers
+  ];
+
+  mesonFlags = [
+    (prev.lib.mesonBool "venus" true)
+    (prev.lib.mesonBool "render-server" false)
+    (prev.lib.mesonEnable "drm" false)
+  ];
+})
