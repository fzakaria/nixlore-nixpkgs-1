From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpu_features: init at 0.9.0
Date: Thu, 08 Aug 2024 18:03:57 +0000
Message-ID: <333273.patch.178a8c7cd3ab@nixpkgs.nixlore.dev>
In-Reply-To: <333273@nixpkgs.nixlore.dev>
References: <333273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333273/commits/178a8c7cd3ab5ee5eb1f14cfe2ceaa487214cd3f
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpu_features/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpu_features/package.nix

diff --git a/pkgs/by-name/cp/cpu_features/package.nix b/pkgs/by-name/cp/cpu_features/package.nix
new file mode 100644
index 000000000000..2e0c26314192
--- /dev/null
+++ b/pkgs/by-name/cp/cpu_features/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  static ? stdenv.hostPlatform.isStatic,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cpu_features";
+  version = "0.9.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "cpu_features";
+    rev = "v${version}";
+    hash = "sha256-uXN5crzgobNGlLpbpuOxR+9QVtZKrWhxC/UjQEakJwk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
+
+  meta = with lib; {
+    description = "A cross platform C99 library to get cpu features at runtime";
+    homepage = "https://github.com/google/cpu_features";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ renesat ];
+  };
+}
