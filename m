From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libyapi: init at 2.1.16695
Date: Wed, 07 May 2025 19:22:37 +0000
Message-ID: <405028.patch.3cd419894d8b@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/3cd419894d8b5038b4667b91113bbaa9f307e3eb
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libyapi/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libyapi/package.nix

diff --git a/pkgs/by-name/li/libyapi/package.nix b/pkgs/by-name/li/libyapi/package.nix
new file mode 100644
index 000000000000..cb86d2750dd4
--- /dev/null
+++ b/pkgs/by-name/li/libyapi/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libyapi";
+  version = "2.1.16695";
+
+  src = fetchFromGitHub {
+    owner = "yoctopuce";
+    repo = "yoctolib_cpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W2yBEb/5Idjh+n08OCtJ4nfW8jtsR1LfvOjmnu4WiPA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/Sources/yapi";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Upstream only builds a static library; the Python bindings dlopen a shared one.
+  # The CMake project also has no install rules.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_library (yapi STATIC" "add_library (yapi SHARED"
+    echo 'install(TARGETS yapi)' >> CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ libusb1 ];
+
+  meta = {
+    description = "Low-level C library used by the Yoctopuce programming libraries";
+    homepage = "https://www.yoctopuce.com/EN/libraries.php";
+    downloadPage = "https://github.com/yoctopuce/yoctolib_cpp";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ bohreromir ];
+    platforms = lib.platforms.linux;
+  };
+})
