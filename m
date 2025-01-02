From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pybind11-abseil: init at 202402.0
Date: Thu, 02 Jan 2025 14:36:52 +0000
Message-ID: <370254.patch.e677634be534@nixpkgs.nixlore.dev>
In-Reply-To: <370254@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254/commits/e677634be534ebefd7176cc219589cbfaea8a975
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pybind11-abseil/package.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/py/pybind11-abseil/package.nix

diff --git a/pkgs/by-name/py/pybind11-abseil/package.nix b/pkgs/by-name/py/pybind11-abseil/package.nix
new file mode 100644
index 000000000000..cf7edce85f91
--- /dev/null
+++ b/pkgs/by-name/py/pybind11-abseil/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  abseil-cpp,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pybind11-abseil";
+  version = "202402.0";
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11_abseil";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hFVuGzEFqAEm2p2RmfhFtLB6qOqNuVNcwcLh8dIWi0k=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ python3.pkgs.pybind11 ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL-CPP" "${abseil-cpp.src}")
+    (lib.cmakeFeature "CMAKE_INSTALL_PYDIR" "${placeholder "out"}/${python3.sitePackages}")
+  ];
+
+  meta = {
+    description = "Pybind11 bindings for the Abseil C++ Common Libraries";
+    homepage = "https://github.com/pybind/pybind11_abseil";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+})
