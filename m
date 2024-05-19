From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fermi2: init at unstable-2021-05-21
Date: Sun, 19 May 2024 21:54:20 +0000
Message-ID: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
In-Reply-To: <312995@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995/commits/602605237b42660be3b3deab3fef3a0576140a7a
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiddit dependency.
---
 pkgs/by-name/fe/fermi2/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fe/fermi2/package.nix

diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
new file mode 100644
index 000000000000..9d391b476edc
--- /dev/null
+++ b/pkgs/by-name/fe/fermi2/package.nix
@@ -0,0 +1,34 @@
+{
+  config,
+  lib,
+  fetchFromGitHub,
+  zlib,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "fermi2";
+  version = "0.1-unstable-2021-05-21";
+  src = fetchFromGitHub {
+    owner = "lh3";
+    repo = "fermi2";
+    rev = "cb1410972b2bd330883823116931ae67ead8b30f";
+    hash = "sha256-jDn1OBuGWDMEHI5A3R9meOykEGM6yjItSnUpx36DxgA=";
+  };
+  buildInputs = [ zlib ];
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 fermi2 -t $out/bin
+
+    runHook postInstall
+  '';
+  meta = {
+    homepage = "https://github.com/lh3/fermi2";
+    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes";
+    mainProgram = "fermi2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ apraga ];
+    platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.unix;
+  };
+}
