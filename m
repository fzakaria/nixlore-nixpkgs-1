From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] l8w8jwt: init at 2.5.0
Date: Tue, 24 Jun 2025 17:37:08 +0000
Message-ID: <419637.patch.05810d4eb44f@nixpkgs.nixlore.dev>
In-Reply-To: <419637@nixpkgs.nixlore.dev>
References: <419637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419637/commits/05810d4eb44fa65223cda52e93e3922df70d6bbb
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/l8/l8w8jwt/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/l8/l8w8jwt/package.nix

diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
new file mode 100644
index 000000000000..8449da40c884
--- /dev/null
+++ b/pkgs/by-name/l8/l8w8jwt/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "l8w8jwt";
+  version = "2.5.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "GlitchedPolygons";
+    repo = "l8w8jwt";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-aR3r84AYvCNx3jm9lB1qtbbEh9rU3LTkI+TK9LPQaPk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DL8W8JWT_PACKAGE=On"
+    (lib.cmakeBool "L8W8JWT_ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  # chillibuff header isn't installed correctly
+  preConfigure = ''
+    mv lib/chillbuff/include/chillbuff.h include/
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ./run_tests
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p -m777 $out/include $out/lib64
+    cp -pr $src/include/l8w8jwt $out/include
+    cp -pr l8w8jwt/bin/release/libl8w8jwt.a $out/lib64
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Minimal, OpenSSL-less and super lightweight JWT library written in C";
+    homepage = "https://codeberg.org/GlitchedPolygons/l8w8jwt";
+    changelog = "https://codeberg.org/GlitchedPolygons/l8w8jwt/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jherland ];
+    platforms = lib.platforms.unix;
+  };
+})
