From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] demucs-cpp: init at 0.0.4-alpha
Date: Tue, 12 Nov 2024 20:29:08 +0000
Message-ID: <355508.patch.475ef358c517@nixpkgs.nixlore.dev>
In-Reply-To: <355508@nixpkgs.nixlore.dev>
References: <355508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355508/commits/475ef358c517e491930027b202d6fb2325009cda
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/demucs-cpp/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/de/demucs-cpp/package.nix

diff --git a/pkgs/by-name/de/demucs-cpp/package.nix b/pkgs/by-name/de/demucs-cpp/package.nix
new file mode 100644
index 000000000000..4ed2906f6bbb
--- /dev/null
+++ b/pkgs/by-name/de/demucs-cpp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  blas,
+}:
+stdenv.mkDerivation rec {
+  pname = "demucs-cpp";
+  version = "0.0.4-alpha";
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "sevagh";
+    repo = "demucs.cpp";
+    rev = "v${version}";
+    hash = "sha256-STbD2bJnMhcglkNKzExZbteFbmT1lDnfnhJPuV3TgAk=";
+  };
+
+  buildInputs = [ blas ];
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv *.cpp.main $out/bin
+  '';
+
+  meta = with lib; {
+    description = ''
+      C++17 port of Demucs v3 (hybrid) and v4 (hybrid transformer) models with ggml and Eigen3.
+      The weights are not included and need to be downloaded, as explained here:
+      https://github.com/sevagh/demucs.cpp/tree/main?tab=readme-ov-file#download-weights
+    '';
+    homepage = "https://github.com/sevagh/demucs.cpp";
+    license = licenses.mit;
+    mainProgram = "demucs_mt.cpp.main";
+    maintainers = with maintainers; [ lenny ];
+  };
+}
