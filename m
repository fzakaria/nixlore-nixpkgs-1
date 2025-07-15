From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 16:15:49 +0000
Message-ID: <425484.patch.642a77f88ef0@nixpkgs.nixlore.dev>
In-Reply-To: <425484@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484/commits/642a77f88ef0900c61f0007ebb1dd2fe1aba7097
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper1-gpl/package.nix        | 63 +++++++++++++++++++
 .../pi/piper1-gpl/prevent-download.patch      | 13 ++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/pi/piper1-gpl/package.nix
 create mode 100644 pkgs/by-name/pi/piper1-gpl/prevent-download.patch

diff --git a/pkgs/by-name/pi/piper1-gpl/package.nix b/pkgs/by-name/pi/piper1-gpl/package.nix
new file mode 100644
index 000000000000..b3e8f68e6713
--- /dev/null
+++ b/pkgs/by-name/pi/piper1-gpl/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  sonic,
+}:
+let
+  espeak-ng-src = fetchFromGitHub {
+    owner = "espeak-ng";
+    repo = "espeak-ng";
+    rev = "212928b394a96e8fd2096616bfd54e17845c48f6";
+    hash = "sha256-cDHna7U69/ZF8itwmKsKcl7JtaFfaJ3Hm4/nnhmZfS8=";
+  };
+in
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "piper1-gpl";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OHF-Voice";
+    repo = "piper1-gpl";
+    rev = "v${version}";
+    hash = "sha256-WDMIXsbUzJ5XnA/KUVUPQKZzkqrXagzAOrhFtLR4fGk=";
+  };
+
+  build-system = with python3.pkgs; [
+    cmake
+    ninja
+    scikit-build
+    setuptools
+    wheel
+  ];
+
+  patches = [ ./prevent-download.patch ];
+
+  postConfigure = ''
+    cd /build/source
+    mkdir -p /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src
+    cp -r ${espeak-ng-src} /build/source/_skbuild/linux-x86_64-3.13/cmake-build/espeak_ng/src/espeak_ng_external
+  '';
+
+  dependencies = [
+    sonic
+    python3.pkgs.onnxruntime
+    python3.pkgs.flask
+  ];
+
+  pythonImportsCheck = [
+    "piper"
+  ];
+
+  meta = {
+    description = "Fast and local neural text-to-speech engine";
+    homepage = "https://github.com/OHF-Voice/piper1-gpl";
+    changelog = "https://github.com/OHF-Voice/piper1-gpl/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "piper1-gpl";
+  };
+}
diff --git a/pkgs/by-name/pi/piper1-gpl/prevent-download.patch b/pkgs/by-name/pi/piper1-gpl/prevent-download.patch
new file mode 100644
index 000000000000..a0bb53adb4b4
--- /dev/null
+++ b/pkgs/by-name/pi/piper1-gpl/prevent-download.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2db7493..80957dd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -44,6 +44,8 @@ ExternalProject_Add(espeak_ng_external
+         ${ESPEAKNG_STATIC_LIB}
+         ${UCD_STATIC_LIB}
+     UPDATE_DISCONNECTED TRUE
++    DOWNLOAD_COMMAND ""
++    UPDATE_COMMAND ""
+ )
+
+ include_directories(
