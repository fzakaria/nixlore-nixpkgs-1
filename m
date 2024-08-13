From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libilbc: init at 3.0.4
Date: Tue, 13 Aug 2024 21:09:56 +0000
Message-ID: <334478.patch.f236d96d3bc1@nixpkgs.nixlore.dev>
In-Reply-To: <334478@nixpkgs.nixlore.dev>
References: <334478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334478/commits/f236d96d3bc15b0c86efdb1beaae30203ceacdcf
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libilbc/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/li/libilbc/package.nix

diff --git a/pkgs/by-name/li/libilbc/package.nix b/pkgs/by-name/li/libilbc/package.nix
new file mode 100644
index 000000000000..e2d2ab71bdb8
--- /dev/null
+++ b/pkgs/by-name/li/libilbc/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  lib,
+  cmake,
+  ninja,
+  pkg-config,
+  abseil-cpp_202103,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libilbc";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "TimothyGu";
+    repo = "libilbc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GpvHDyvmWPxSt0K5PJQrTso61vGGWHkov7U9/LPrDBU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ abseil-cpp_202103 ];
+
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+    "doc"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = with lib; {
+    description = "Packaged version of iLBC codec from the WebRTC project";
+    homepage = "https://github.com/TimothyGu/libilbc";
+    changelog = "https://github.com/TimothyGu/libilbc/blob/v${finalAttrs.version}/NEWS.md";
+    maintainers = with maintainers; [ jopejoe1 ];
+    pkgConfigModules = [ "lilbc" ];
+    platforms = platforms.all;
+    license = licenses.bsd3;
+  };
+})
