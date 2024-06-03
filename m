From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ananicy-cpp: move to by-name
Date: Mon, 03 Jun 2024 19:40:08 +0000
Message-ID: <317011.patch.b0f36d1abffd@nixpkgs.nixlore.dev>
In-Reply-To: <317011@nixpkgs.nixlore.dev>
References: <317011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317011/commits/b0f36d1abffd089920cdc1e9934ab907979b7745
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f5f2746ade58a454b513118644c519854e36f5d)
---
 pkgs/by-name/an/ananicy-cpp/package.nix | 70 +++++++++++++++++++++++++
 pkgs/misc/ananicy-cpp/default.nix       | 70 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/an/ananicy-cpp/package.nix
 delete mode 100644 pkgs/misc/ananicy-cpp/default.nix

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
new file mode 100644
index 000000000000..9a771a470339
--- /dev/null
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -0,0 +1,70 @@
+{ lib
+, clangStdenv
+, fetchFromGitLab
+, cmake
+, pkg-config
+, spdlog
+, nlohmann_json
+, systemd
+, libbpf
+, elfutils
+, bpftools
+, zlib
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "ananicy-cpp";
+  version = "1.1.1";
+
+  src = fetchFromGitLab {
+    owner = "ananicy-cpp";
+    repo = "ananicy-cpp";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-oPinSc00+Z6SxjfTh7DttcXSjsLv1X0NI+O37C8M8GY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    bpftools
+  ];
+
+  buildInputs = [
+    spdlog
+    nlohmann_json
+    systemd
+    libbpf
+    elfutils
+    zlib
+  ];
+
+  # BPF A call to built-in function '__stack_chk_fail' is not supported.
+  hardeningDisable = [ "stackprotector" ];
+
+  cmakeFlags = [
+    "-DUSE_EXTERNAL_JSON=ON"
+    "-DUSE_EXTERNAL_SPDLOG=ON"
+    "-DUSE_EXTERNAL_FMTLIB=ON"
+    "-DUSE_BPF_PROC_IMPL=ON"
+    "-DBPF_BUILD_LIBBPF=OFF"
+    "-DENABLE_SYSTEMD=ON"
+    "-DVERSION=${version}"
+  ];
+
+  postInstall = ''
+    rm -rf "$out"/include
+    rm -rf "$out"/lib/cmake
+  '';
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/ananicy-cpp/ananicy-cpp";
+    description = "Rewrite of ananicy in c++ for lower cpu and memory usage";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ artturin ];
+    mainProgram = "ananicy-cpp";
+  };
+}
diff --git a/pkgs/misc/ananicy-cpp/default.nix b/pkgs/misc/ananicy-cpp/default.nix
deleted file mode 100644
index 9a771a470339..000000000000
--- a/pkgs/misc/ananicy-cpp/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, clangStdenv
-, fetchFromGitLab
-, cmake
-, pkg-config
-, spdlog
-, nlohmann_json
-, systemd
-, libbpf
-, elfutils
-, bpftools
-, zlib
-}:
-
-clangStdenv.mkDerivation rec {
-  pname = "ananicy-cpp";
-  version = "1.1.1";
-
-  src = fetchFromGitLab {
-    owner = "ananicy-cpp";
-    repo = "ananicy-cpp";
-    rev = "v${version}";
-    fetchSubmodules = true;
-    sha256 = "sha256-oPinSc00+Z6SxjfTh7DttcXSjsLv1X0NI+O37C8M8GY=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    bpftools
-  ];
-
-  buildInputs = [
-    spdlog
-    nlohmann_json
-    systemd
-    libbpf
-    elfutils
-    zlib
-  ];
-
-  # BPF A call to built-in function '__stack_chk_fail' is not supported.
-  hardeningDisable = [ "stackprotector" ];
-
-  cmakeFlags = [
-    "-DUSE_EXTERNAL_JSON=ON"
-    "-DUSE_EXTERNAL_SPDLOG=ON"
-    "-DUSE_EXTERNAL_FMTLIB=ON"
-    "-DUSE_BPF_PROC_IMPL=ON"
-    "-DBPF_BUILD_LIBBPF=OFF"
-    "-DENABLE_SYSTEMD=ON"
-    "-DVERSION=${version}"
-  ];
-
-  postInstall = ''
-    rm -rf "$out"/include
-    rm -rf "$out"/lib/cmake
-  '';
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/ananicy-cpp/ananicy-cpp";
-    description = "Rewrite of ananicy in c++ for lower cpu and memory usage";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ artturin ];
-    mainProgram = "ananicy-cpp";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e8ed9053280..6555e8efe6a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28248,8 +28248,6 @@ with pkgs;
 
   ananicy = callPackage ../misc/ananicy { };
 
-  ananicy-cpp = callPackage ../misc/ananicy-cpp { };
-
   andagii = callPackage ../data/fonts/andagii { };
 
   andika = callPackage ../data/fonts/andika { };
