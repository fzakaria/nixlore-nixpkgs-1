From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kvazaar: init at 2.3.1
Date: Fri, 25 Oct 2024 13:53:10 +0000
Message-ID: <351176.patch.5e29fe353405@nixpkgs.nixlore.dev>
In-Reply-To: <351176@nixpkgs.nixlore.dev>
References: <351176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351176/commits/5e29fe353405fea970eec69ae76638c606886886
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/kv/kvazaar/package.nix

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
new file mode 100644
index 000000000000..9fe102f82d5c
--- /dev/null
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kvazaar";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ultravideo";
+    repo = "kvazaar";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-d/OkX18nyHSQXJgNhBtiCLb/Fe8Y/MpddXxLpNMZiXI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Open-source HEVC encoder";
+    homepage = "https://github.com/ultravideo/kvazaar";
+    changelog = "https://github.com/ultravideo/kvazaar/releases/tag/v${finalAttrs.version}";
+    pkgConfigModules = [ "kvazaar" ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+})
