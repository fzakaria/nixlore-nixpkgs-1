From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eigenrand: init at 0.5.1
Date: Sun, 08 Sep 2024 09:32:27 +0000
Message-ID: <340476.patch.c3cc52fe6bd5@nixpkgs.nixlore.dev>
In-Reply-To: <340476@nixpkgs.nixlore.dev>
References: <340476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340476/commits/c3cc52fe6bd57b56ee5a871b8f2ecf7f5fc859c6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ei/eigenrand/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ei/eigenrand/package.nix

diff --git a/pkgs/by-name/ei/eigenrand/package.nix b/pkgs/by-name/ei/eigenrand/package.nix
new file mode 100644
index 000000000000..d3014ff9d75f
--- /dev/null
+++ b/pkgs/by-name/ei/eigenrand/package.nix
@@ -0,0 +1,48 @@
+{
+  cmake,
+  eigen,
+  fetchFromGitHub,
+  gtest,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eigenrand";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "bab2min";
+    repo = "EigenRand";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mrpkWIb6kfLvppmIfzhjF1/3m1zSd8XG1D07V6Zjlu0=";
+  };
+
+  # Avoid downloading googletest: we already have it.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "FetchContent_MakeAvailable(googletest)" \
+      "add_subdirectory(${gtest.src} googletest SYSTEM)"
+  '';
+
+  postInstall = ''
+    # Remove installed tests and googletest stuff
+    rm -rf $out/bin $out/include/gmock $out/include/gtest $out/lib
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [ eigen ];
+  checkInputs = [ gtest ];
+
+  doCheck = true;
+
+  cmakeFlags = [ "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;EigenRand-test" ];
+
+  meta = {
+    description = "Fastest Random Distribution Generator for Eigen";
+    homepage = "https://github.com/bab2min/EigenRand";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
