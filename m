From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] todds: init at 0.4.1
Date: Thu, 18 Apr 2024 01:32:21 +0000
Message-ID: <304943.patch.ba9f1baf6d6f@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943/commits/ba9f1baf6d6ff8fed08686b95e19638f7e14af69
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todds/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/to/todds/package.nix

diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
new file mode 100644
index 000000000000..1f6fe196c546
--- /dev/null
+++ b/pkgs/by-name/to/todds/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  fmt,
+  hyperscan,
+  ispc,
+  opencv,
+  tbb_2021_11,
+}:
+stdenv.mkDerivation rec {
+  pname = "todds";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "todds-encoder";
+    repo = "todds";
+    rev = version;
+    hash = "sha256-LMs8V1NacVgzXUrp6JVIo2Qh/wMpNCUjUbf13FD/7cI=";
+    fetchSubmodules = false;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    boost
+    fmt
+    hyperscan
+    opencv
+    tbb_2021_11
+    ispc
+  ];
+
+  meta = with lib; {
+    description = "A CPU-based DDS encoder optimized for fast batch conversions with high encoding quality";
+    homepage = "https://github.com/todds-encoder/todds";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [vinnymeller];
+    mainProgram = "todds";
+    platforms = platforms.all;
+  };
+}
