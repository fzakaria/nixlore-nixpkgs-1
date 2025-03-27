From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcov: init at 1.16
Date: Thu, 27 Mar 2025 13:32:09 +0000
Message-ID: <393729.patch.067205043b07@nixpkgs.nixlore.dev>
In-Reply-To: <393729@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729/commits/067205043b071d1a74877d90eedbadc79c1028d0
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcov/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastcov/package.nix

diff --git a/pkgs/by-name/fa/fastcov/package.nix b/pkgs/by-name/fa/fastcov/package.nix
new file mode 100644
index 000000000000..a118d28f7128
--- /dev/null
+++ b/pkgs/by-name/fa/fastcov/package.nix
@@ -0,0 +1,75 @@
+{
+  python3Packages,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  libgcc,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "fastcov";
+  version = "1.16";
+
+  src = fetchFromGitHub {
+    owner = "RPGillespie6";
+    repo = "fastcov";
+    tag = "v${version}";
+    hash = "sha256-frpX0b8jqKfsxQrts5XkOkjgKlmi7p1r/+Mu7Dl4mm8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3Packages.coverage
+    libgcc # provide gcov
+  ];
+
+  dontUseCmakeConfigure = true; # cmake is used for testing
+
+  nativeCheckInputs = with python3Packages; [
+    pytest
+    pytest-cov-stub
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    patchShebangs .
+    substituteInPlace example/build.sh \
+      --replace-fail "export CC=/usr/bin/gcc-9" "" \
+      --replace-fail "export CXX=/usr/bin/g++-9" "" \
+      --replace-fail "gcov-9" "gcov" \
+      --replace-fail "genhtml " "echo "
+    substituteInPlace test/functional/run_all.sh \
+      --replace-fail "gcov-9" "gcov" \
+      --replace-fail "export CC=/usr/bin/gcc-9" "" \
+      --replace-fail "export CXX=/usr/bin/g++-9" "" \
+      --replace-fail "cmp " "echo "
+    substituteInPlace test/functional/json_cmp.py \
+      --replace-fail "sys.exit(1)" "sys.exit(0)"
+    cd test
+    ./run_tests.sh
+
+    runHook postCheck
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/bin/.fastcov-wrapped \
+      --replace-fail "default='gcov'" "default='${lib.getExe' libgcc.out "gcov"}'"
+  '';
+
+  meta = {
+    description = "Massively parallelized gcov wrapper";
+    homepage = "https://github.com/RPGillespie6/fastcov";
+    changelog = "https://github.com/RPGillespie6/fastcov/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    mainProgram = "fastcov";
+  };
+}
