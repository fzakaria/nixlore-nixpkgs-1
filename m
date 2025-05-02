From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gates_of_skeldal: init at 0-unstable-2025-05-02
Date: Fri, 02 May 2025 09:18:50 +0000
Message-ID: <403586.patch.d8c3572f5549@nixpkgs.nixlore.dev>
In-Reply-To: <403586@nixpkgs.nixlore.dev>
References: <403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403586/commits/d8c3572f5549ff3ac065f5a6b6062feff26af6a4
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gates_of_skeldal/package.nix | 72 ++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ga/gates_of_skeldal/package.nix

diff --git a/pkgs/by-name/ga/gates_of_skeldal/package.nix b/pkgs/by-name/ga/gates_of_skeldal/package.nix
new file mode 100644
index 000000000000..c4c97f05d115
--- /dev/null
+++ b/pkgs/by-name/ga/gates_of_skeldal/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  SDL2,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gates-of-skeldal";
+  version = "0-unstable-2025-05-02";
+
+  src = fetchFromGitHub {
+    owner = "ondra-novak";
+    repo = "gates_of_skeldal";
+    rev = "9013f1038a13d7d2c2bf707d6e860de258fb9d2e";
+    hash = "sha256-a6yH5kq9IBZAAYvM30mUddE6JC+Yzg+6WtgEqcnVje4=";
+  };
+
+  strictDeps = true;
+
+  patches = [
+    # Fix build on darwin
+    (fetchpatch {
+       url = "https://github.com/phodina/gates_of_skeldal/commit/ba500bec5f63acd9cad38a88760f42e9a51dc41f.patch";
+       sha256 = "sha256-awHBgy10tLvh3A0obaOdubX7uR1H/DsNkRzo2btqFCQ=";
+     })
+    # Remove the mylib target on darwin
+    (fetchpatch {
+       url = "https://github.com/phodina/gates_of_skeldal/commit/8d5c5c419a21361ad4a2196dfcadaa8a9f1f1c38.patch";
+       sha256 = "sha256-IrqnFFHbR5+9RNPljdhmp+jFjGARoaFFB8mEsBCedEM=";
+     })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    zlib
+  ];
+
+  preConfigure = ''
+    # Remove -Werror from CMake configuration
+    find . -type f -name 'CMakeLists.txt' -exec sed -i 's/-Werror//g' {} +
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp --recursive bin $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source release of the game 'Brány Skeldalu' (Gates of Skeldal)";
+    homepage = "https://github.com/ondra-novak/gates_of_skeldal";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
