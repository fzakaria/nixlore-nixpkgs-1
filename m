From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vboot_reference: rename to vboot-utils
Date: Thu, 19 Jun 2025 03:03:56 +0000
Message-ID: <418036.patch.6015511bd9d0@nixpkgs.nixlore.dev>
In-Reply-To: <418036@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036/commits/6015511bd9d0eb09498457eb04e8778a71554499
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot-utils/package.nix     | 65 +++++++++++++++++++++
 pkgs/by-name/vb/vboot_reference/package.nix | 65 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 66 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/vb/vboot-utils/package.nix
 delete mode 100644 pkgs/by-name/vb/vboot_reference/package.nix

diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
new file mode 100644
index 000000000000..3c9ffbf9a881
--- /dev/null
+++ b/pkgs/by-name/vb/vboot-utils/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitiles,
+  pkg-config,
+  libuuid,
+  openssl,
+  libyaml,
+  xz,
+}:
+
+stdenv.mkDerivation {
+  pname = "vboot_reference";
+  version = "135.16209";
+
+  src = fetchFromGitiles {
+    url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";
+    rev = "bf4b21294a1c2c6b94f400819d3fce4a905b3afe"; # refs/heads/release-R135-16209.B
+    hash = "sha256-frg7NkK173wAHJRedtbJI5jI8Kee/VkByh5DCUzD9OA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libuuid
+    libyaml
+    openssl
+    xz
+  ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "ar qc" '${stdenv.cc.bintools.targetPrefix}ar qc'
+    # Drop flag unrecognized by GCC 9 (for e.g. aarch64-linux)
+    substituteInPlace Makefile \
+      --replace-fail "-Wno-unknown-warning" ""
+
+    patchShebangs scripts
+  '';
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "HOST_ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
+    "USE_FLASHROM=0"
+    # Upstream has weird opinions about DESTDIR
+    # https://chromium.googlesource.com/chromiumos/platform/vboot_reference/+/refs/heads/release-R135-16209.B/Makefile#51
+    "UB_DIR=${placeholder "out"}/bin"
+    "UL_DIR=${placeholder "out"}/lib"
+    "UI_DIR=${placeholder "out"}/include/vboot"
+    "US_DIR=${placeholder "out"}/share/vboot"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/vboot
+    cp -r tests/devkeys* $out/share/vboot/
+  '';
+
+  meta = {
+    description = "Chrome OS partitioning and kernel signing tools";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
deleted file mode 100644
index 3c9ffbf9a881..000000000000
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitiles,
-  pkg-config,
-  libuuid,
-  openssl,
-  libyaml,
-  xz,
-}:
-
-stdenv.mkDerivation {
-  pname = "vboot_reference";
-  version = "135.16209";
-
-  src = fetchFromGitiles {
-    url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";
-    rev = "bf4b21294a1c2c6b94f400819d3fce4a905b3afe"; # refs/heads/release-R135-16209.B
-    hash = "sha256-frg7NkK173wAHJRedtbJI5jI8Kee/VkByh5DCUzD9OA=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libuuid
-    libyaml
-    openssl
-    xz
-  ];
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "ar qc" '${stdenv.cc.bintools.targetPrefix}ar qc'
-    # Drop flag unrecognized by GCC 9 (for e.g. aarch64-linux)
-    substituteInPlace Makefile \
-      --replace-fail "-Wno-unknown-warning" ""
-
-    patchShebangs scripts
-  '';
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "HOST_ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
-    "USE_FLASHROM=0"
-    # Upstream has weird opinions about DESTDIR
-    # https://chromium.googlesource.com/chromiumos/platform/vboot_reference/+/refs/heads/release-R135-16209.B/Makefile#51
-    "UB_DIR=${placeholder "out"}/bin"
-    "UL_DIR=${placeholder "out"}/lib"
-    "UI_DIR=${placeholder "out"}/include/vboot"
-    "US_DIR=${placeholder "out"}/share/vboot"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/vboot
-    cp -r tests/devkeys* $out/share/vboot/
-  '';
-
-  meta = {
-    description = "Chrome OS partitioning and kernel signing tools";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.jmbaur ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4a6e14d7d4e..b3ee95ce368a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1533,6 +1533,7 @@ mapAliases {
   vamp.vampSDK = throw "'vamp.vampSDK' has been renamed to/replaced by 'vamp-plugin-sdk'"; # Converted to throw 2025-10-27
   vaultwarden-vault = throw "'vaultwarden-vault' has been renamed to/replaced by 'vaultwarden.webvault'"; # Converted to throw 2025-10-27
   vbetool = throw "'vbetool' has been removed as it is broken and not maintained upstream."; # Added 2025-06-11
+  vboot_reference = vboot-utils; # Added 2025-11-01
   vc_0_7 = throw "'vc_0_7' has been removed as it was broken, unused in nixpkgs and unmaintained"; # Added 2025-10-20
   vdirsyncerStable = throw "'vdirsyncerStable' has been renamed to/replaced by 'vdirsyncer'"; # Converted to throw 2025-10-27
   ventoy-bin = throw "'ventoy-bin' has been renamed to/replaced by 'ventoy'"; # Converted to throw 2025-10-27
