From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mamba-cpp: init at 2.0.5
Date: Tue, 29 Oct 2024 05:44:48 +0000
Message-ID: <352030.patch.b53b83ac9a98@nixpkgs.nixlore.dev>
In-Reply-To: <352030@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030/commits/b53b83ac9a982a5b45c339a70dd9c97c5aae96dc
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mamba-cpp/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ma/mamba-cpp/package.nix

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
new file mode 100644
index 000000000000..3d501df085ed
--- /dev/null
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bzip2,
+  cmake,
+  cli11,
+  yaml-cpp,
+  nlohmann_json,
+  zstd,
+  reproc,
+  spdlog,
+  tl-expected,
+  libmamba,
+  python3,
+}:
+stdenv.mkDerivation rec {
+  pname = "mamba-cpp";
+  version = "2.0.5";
+
+  src = fetchFromGitHub {
+    owner = "mamba-org";
+    repo = "mamba";
+    rev = "micromamba-${version}";
+    hash = "sha256-o5shAmsplJS2WZ4HhAt1U27KqUheVxZTkjlyxR7EYxI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    python3
+    reproc
+    spdlog
+    nlohmann_json
+    tl-expected
+    zstd
+    bzip2
+    cli11
+    yaml-cpp
+    libmamba
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_MAMBA" true)
+    (lib.cmakeBool "BUILD_SHARED" true)
+    (lib.cmakeBool "BUILD_LIBMAMBA" false)
+  ];
+
+  meta = with lib; {
+    description = "Reimplementation of the conda package manager";
+    homepage = "https://github.com/mamba-org/mamba";
+    license = licenses.bsd3;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ klchen0112 ];
+    mainProgram = "mamba";
+  };
+}
