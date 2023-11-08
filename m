From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fna3d: init at 24.11
Date: Wed, 08 Nov 2023 07:00:18 +0000
Message-ID: <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
In-Reply-To: <266200@nixpkgs.nixlore.dev>
References: <266200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266200/commits/412bca2b38a4018501d352f2d71d984ff0097352
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fna3d/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fn/fna3d/package.nix

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
new file mode 100644
index 000000000000..84e7920a0bd1
--- /dev/null
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  SDL2,
+}:
+stdenv.mkDerivation rec {
+  pname = "fna3d";
+  version = "24.11";
+
+  src = fetchFromGitHub {
+    owner = "FNA-XNA";
+    repo = "FNA3D";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-NTVaPY39acSRibGQjLuh5ZBGC1Zep/rybVcOU0WrNIw=";
+  };
+
+  buildInputs = [ SDL2 ];
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 libFNA3D.so $out/lib/libFNA3D.so
+    ln -s libFNA3D.so $out/lib/libFNA3D.so.0
+    ln -s libFNA3D.so $out/lib/libFNA3D.so.0.${version}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Accuracy-focused XNA4 reimplementation for open platforms";
+    homepage = "https://fna-xna.github.io/";
+    license = lib.licenses.mspl;
+    platforms = lib.platforms.linux;
+    mainProgram = pname;
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+  };
+}
