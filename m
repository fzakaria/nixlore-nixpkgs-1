From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] redumper: init at build_438
Date: Fri, 13 Dec 2024 04:51:20 +0000
Message-ID: <364796.patch.566f5bb03c90@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796/commits/566f5bb03c902226abbfa68a7c259bb979c97723
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/re/redumper/package.nix

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
new file mode 100644
index 000000000000..3c274746a38d
--- /dev/null
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  llvmPackages,
+}:
+
+llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
+  pname = "redumper";
+  version = "438";
+
+  src = fetchFromGitHub {
+    owner = "superg";
+    repo = "redumper";
+    tag = "build_${finalAttrs.version}";
+    hash = "sha256-Ft+fxrKt7Yue+JT6PydWIzwbKGBX/VzLjjsADD7mqy0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    llvmPackages.clang-tools
+  ];
+
+  # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
+  cmakeFlags = [
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+    "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
+    "-DREDUMPER_CLANG_LINK_OPTIONS=" # overrides the '-static' default
+  ];
+
+  # Leads to: clang++: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_compile_options($<$<COMPILE_LANGUAGE:CXX>:-stdlib=libc++>)' ""
+  '';
+
+  meta = {
+    homepage = "https://github.com/superg/redumper";
+    description = "Low level CD dumper utility";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ hughobrien ];
+    platforms = lib.platforms.linux;
+  };
+})
