From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lunapnr: init at 0.1.6
Date: Fri, 28 Jun 2024 13:32:02 +0000
Message-ID: <323156.patch.5f626a0077ca@nixpkgs.nixlore.dev>
In-Reply-To: <323156@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156/commits/5f626a0077cad0bf944fc1915b5c74430c26a108
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunapnr/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/lu/lunapnr/package.nix

diff --git a/pkgs/by-name/lu/lunapnr/package.nix b/pkgs/by-name/lu/lunapnr/package.nix
new file mode 100644
index 000000000000..00fa186ee7e2
--- /dev/null
+++ b/pkgs/by-name/lu/lunapnr/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, fetchFromGitHub
+, fetchFromBitbucket
+, gcc11Stdenv
+
+  # dependencies
+, boost
+, cmake
+, eigen
+, ninja
+, opensta
+, python3
+, qt5
+}:
+
+let
+  version = "0.1.6";
+
+  tinysvgpp = fetchFromBitbucket {
+    owner = "trcwm";
+    repo = "tinysvgpp";
+    rev = "2589ed";
+    hash = "sha256-VmD1NJUPUET1LMHn6IPTLaSJ0HEk/Q158xT0+3R9LFc=";
+  };
+in
+gcc11Stdenv.mkDerivation {
+  pname = "lunapnr";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "asicsforthemasses";
+    repo = "LunaPnR";
+    rev = "v${version}";
+    hash = "sha256-Xyt+isrMmy3MaN3cv1gsx3tOM30KLnbcaWJYgKhwjRU=";
+  };
+
+  patchPhase = ''
+    cp -r ${tinysvgpp}/* contrib/tinysvgpp
+    substituteInPlace contrib/CMakeLists.txt \
+      --replace-fail 'find_package(Git REQUIRED)' ''' \
+      --replace-fail 'if(NOT EXISTS tinysvgpp/CMakeLists.txt)' 'if(FALSE)'
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'enable_testing()' ''' \
+      --replace-fail 'add_subdirectory(test)' ''' \
+      --replace-fail 'DESTINATION ''${LUNA_INSTALL_PREFIX}/bin)' "DESTINATION $out/bin)"
+
+    substituteInPlace gui/src/mainwindow.cpp \
+      --replace-fail 'settings.value("opensta_location", "/usr/local/bin/sta").toString()' 'QString("${opensta}/bin/sta")'
+  '';
+
+  buildInputs = [ qt5.qtbase qt5.qttools eigen boost ];
+  propagatedBuildInputs = [ python3 ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook cmake ninja ];
+
+  # broken as tools/doctool is used before it is being built
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "A robust place and route tool intended for IC processes with features sizes greater than 100nm";
+    homepage = "https://www.asicsforthemasses.com";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+  };
+}
