From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box2d-lite: init at 1.0.1
Date: Sun, 20 Apr 2025 14:00:07 +0000
Message-ID: <400336.patch.bfe884f35ac3@nixpkgs.nixlore.dev>
In-Reply-To: <400336@nixpkgs.nixlore.dev>
References: <400336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400336/commits/bfe884f35ac322e3bf62212cca14d2a2ef9e81f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box2d-lite/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bo/box2d-lite/package.nix

diff --git a/pkgs/by-name/bo/box2d-lite/package.nix b/pkgs/by-name/bo/box2d-lite/package.nix
new file mode 100644
index 000000000000..5eddbc3a5e0d
--- /dev/null
+++ b/pkgs/by-name/bo/box2d-lite/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
+
+  # buildInputs
+  libX11,
+  libXcursor,
+  libXi,
+  libXinerama,
+  libXrandr,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "box2d-lite";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "erincatto";
+    repo = "box2d-lite";
+    tag = finalAttrs.version;
+    hash = "sha256-XilbE1HsDgpTvmz2EmcF9OZBHkabNxuBAo08al0Zixo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BOX2D_BUILD_SAMPLES" false)
+  ];
+
+  buildInputs = [
+    libX11
+    libXcursor
+    libXi
+    libXinerama
+    libXrandr
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "''${!outputLib}"/lib
+    install -Dm0644 src/*{.a,.so} "''${!outputLib}"/lib
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Small 2D physics engine";
+    homepage = "https://github.com/erincatto/box2d-lite";
+    changelog = "https://github.com/erincatto/box2d-lite/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.all;
+  };
+})
