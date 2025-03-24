From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] benzene: init at 0-unstable-2022-12-18
Date: Mon, 24 Mar 2025 14:25:41 +0000
Message-ID: <392722.patch.7fc6da2600da@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/7fc6da2600da4464ca35c7a2c293b69cfaf8829d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a60eddf7211d15aff5ace9a87686ad6ad6eafccd)
---
 pkgs/by-name/be/benzene/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/be/benzene/package.nix

diff --git a/pkgs/by-name/be/benzene/package.nix b/pkgs/by-name/be/benzene/package.nix
new file mode 100644
index 000000000000..db669662e2d0
--- /dev/null
+++ b/pkgs/by-name/be/benzene/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  db,
+}:
+stdenv.mkDerivation {
+  pname = "benzene";
+  version = "0-unstable-2022-12-18";
+
+  src = fetchFromGitHub {
+    owner = "cgao3";
+    repo = "benzene-vanilla-cmake";
+    rev = "95614769bafc9850a3cc54974660bb1795db6086";
+    hash = "sha256-3DX/OVjKXyeOmO6P6iz1FTkNQ0n7vUFkKQ5Ac+7t3l4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    db
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '-DABS_TOP_SRCDIR="''${top_srcdir}"' '-DABS_TOP_SRCDIR="$ENV{out}"' \
+      --replace-fail '-DDATADIR="''${pkgdatadir}"' '-DDATADIR="$ENV{out}/share"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp src/mohex/mohex $out/bin/mohex
+    cp src/wolve/wolve $out/bin/wolve
+    cp -r ../share $out/share/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Software for playing and solving the game of Hex";
+    homepage = "https://github.com/cgao3/benzene-vanilla-cmake";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ eilvelia ];
+  };
+}
