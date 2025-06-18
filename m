From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abb_librws: init at 0-unstable-2023-02-22
Date: Wed, 18 Jun 2025 12:17:31 +0000
Message-ID: <417825.patch.918ed12083ef@nixpkgs.nixlore.dev>
In-Reply-To: <417825@nixpkgs.nixlore.dev>
References: <417825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417825/commits/918ed12083ef4ec4cd8be981c2c30a658ca214af
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abb-librws/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ab/abb-librws/package.nix

diff --git a/pkgs/by-name/ab/abb-librws/package.nix b/pkgs/by-name/ab/abb-librws/package.nix
new file mode 100644
index 000000000000..4d8173cefc05
--- /dev/null
+++ b/pkgs/by-name/ab/abb-librws/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  poco,
+}:
+
+stdenv.mkDerivation {
+  pname = "abb-librws";
+  version = "0-unstable-2023-02-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-industrial";
+    repo = "abb_librws";
+    rev = "9ba08371482f3975f364011db9b1368fa0fc6b32";
+    hash = "sha256-+VSc5sjh7pGqsIpFJt3AWcO7z3KEZ4dPflHsmZ1R4CU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    poco
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "C++ library for interfacing with ABB robot controllers through the Robot Web Services (RWS) interface";
+    homepage = "https://github.com/ros-industrial/abb_librws";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      tetov
+    ];
+  };
+}
