From: "ShaddyDC" <shaddythefirst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collada2gltf: init at 2.1.5
Date: Tue, 05 Dec 2023 18:37:28 +0000
Message-ID: <272318.patch.22abaaf24e91@nixpkgs.nixlore.dev>
In-Reply-To: <272318@nixpkgs.nixlore.dev>
References: <272318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272318/commits/22abaaf24e9126005425ff5c1de49bf4a9a52290
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collada2gltf/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/co/collada2gltf/package.nix

diff --git a/pkgs/by-name/co/collada2gltf/package.nix b/pkgs/by-name/co/collada2gltf/package.nix
new file mode 100644
index 000000000000..7b32f6781c5b
--- /dev/null
+++ b/pkgs/by-name/co/collada2gltf/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  gcc10Stdenv,
+  lib,
+  cmake,
+}:
+gcc10Stdenv.mkDerivation rec {
+  pname = "COLLADA2GLTF";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "COLLADA2GLTF";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-3Eo1qS6S5vlc/d2WB4iDJTjUnwMUrx9+Ln6n8PYU5qA=";
+    fetchSubmodules = true;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 COLLADA2GLTF-bin $out/bin/COLLADA2GLTF
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Command-line tool to convert COLLADA (.dae) files to glTF";
+    homepage = "https://github.com/KhronosGroup/COLLADA2GLTF";
+    license = lib.licenses.bsd3;
+    mainProgram = "COLLADA2GLTF";
+    maintainers = with lib.maintainers; [ shaddydc ];
+    platforms = with lib.platforms; unix ++ windows;
+  };
+}
