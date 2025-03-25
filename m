From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neargye-semver: init at 0.3.1
Date: Tue, 25 Mar 2025 09:15:43 +0000
Message-ID: <393018.patch.3757e47ad2c4@nixpkgs.nixlore.dev>
In-Reply-To: <393018@nixpkgs.nixlore.dev>
References: <393018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393018/commits/3757e47ad2c4d7cd18412145ecc56b53927398bb
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neargye-semver/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ne/neargye-semver/package.nix

diff --git a/pkgs/by-name/ne/neargye-semver/package.nix b/pkgs/by-name/ne/neargye-semver/package.nix
new file mode 100644
index 000000000000..948b5bd82a8b
--- /dev/null
+++ b/pkgs/by-name/ne/neargye-semver/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neargye-semver";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Neargye";
+    repo = "semver";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-0HOp+xzo8xcCUUgtSh87N9DXP5P0odBaYXhcDzOiiXE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  doCheck = true;
+
+  # Install headers
+  postInstall = ''
+    mkdir -p $out/include
+    cp -r $src/include/* $out/include/
+  '';
+
+  meta = {
+    description = "C++17 header-only dependency-free versioning library complying with Semantic Versioning 2.0.0";
+    homepage = "https://github.com/Neargye/semver";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
