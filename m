From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gfxstream: init at unstable-2023-12-19
Date: Thu, 21 Dec 2023 13:34:18 +0000
Message-ID: <275820.patch.a99a9a52eb56@nixpkgs.nixlore.dev>
In-Reply-To: <275820@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820/commits/a99a9a52eb56c9cec9a70bfcebc136bd2ea06e05
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfxstream/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gf/gfxstream/package.nix

diff --git a/pkgs/by-name/gf/gfxstream/package.nix b/pkgs/by-name/gf/gfxstream/package.nix
new file mode 100644
index 000000000000..f4046c094302
--- /dev/null
+++ b/pkgs/by-name/gf/gfxstream/package.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, fetchFromGitiles
+, aemu
+, meson
+, pkg-config
+, ninja
+, python3
+, vulkan-headers
+, vulkan-utility-libraries
+, glm
+, libglvnd
+, xorg
+, lib
+, vulkan-loader
+}:
+
+stdenv.mkDerivation {
+  pname = "gfxstream";
+  version = "unstable-2023-12-19";
+  src = fetchFromGitiles {
+    url = "https://android.googlesource.com/platform/hardware/google/gfxstream";
+    rev = "5ef37b16f4777f6052903ffcdf96ad0bb87e1572";
+    hash = "sha256-xUKDGTwF05oojuFhs1ruDPmRdOnkGuYo4IK7KdTYZ0k=";
+  };
+  buildInputs = [
+    aemu
+    glm
+    libglvnd
+    vulkan-headers
+    vulkan-utility-libraries
+    xorg.libX11
+  ];
+  mesonFlags = [
+    "-Ddecoders=gles,vulkan,composer"
+  ];
+  postFixup = ''
+    patchelf --set-rpath "$(patchelf --print-rpath "$f"):${vulkan-loader}/lib" "$out/lib/libgfxstream_backend.so"
+  '';
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    python3
+  ];
+
+  meta = with lib; {
+    description = "Graphics Streaming Kit is a code generator that makes it easier to serialize and forward graphics API calls i.e. for remote rendering.";
+    homepage = "https://android.googlesource.com/platform/hardware/google/gfxstream";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mic92 ];
+  };
+}
