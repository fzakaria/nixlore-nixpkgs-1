From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhydrogen: init at 0-unstable-2024-11-04
Date: Thu, 14 Nov 2024 19:44:33 +0000
Message-ID: <355982.patch.a6864728df95@nixpkgs.nixlore.dev>
In-Reply-To: <355982@nixpkgs.nixlore.dev>
References: <355982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355982/commits/a6864728df9528fa73175313cc1c8ce1d016b804
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhydrogen/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/libhydrogen/package.nix

diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
new file mode 100644
index 000000000000..a1c7a783d23a
--- /dev/null
+++ b/pkgs/by-name/li/libhydrogen/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  testers,
+}:
+let
+  static = stdenv.hostPlatform.isStatic;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libhydrogen";
+  version = "0-unstable-2024-11-04";
+
+  src = fetchFromGitHub {
+    owner = "jedisct1";
+    repo = "libhydrogen";
+    rev = "576a38bfd14357326a9727f977b46014363eeec8";
+    hash = "sha256-C8e3qsG9u9QQQ8hm8rLxL0CDA20SdcO9ChqhBFVQ7oE=";
+  };
+
+  doCheck = true;
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  # by default upstream builds a static library, but we want both (unless isStatic)
+  mesonFlags = lib.optional (!static) [ "--default-library=both" ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+  postInstall = ''
+    mkdir -p $dev/lib/
+    mv $out/lib/libhydrogen.a $dev/lib/
+    mv $out/lib/pkgconfig $dev/lib/
+  '';
+
+  meta = {
+    description = "Small, easy-to-use, hard-to-misuse cryptographic library";
+    homepage = "https://libhydrogen.org";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ramblurr ];
+    pkgConfigModules = [ "libhydrogen" ];
+    platforms = lib.platforms.all;
+  };
+})
