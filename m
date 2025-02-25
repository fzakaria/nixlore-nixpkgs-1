From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpat: init at 1.3.0
Date: Tue, 25 Feb 2025 00:31:50 +0000
Message-ID: <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
In-Reply-To: <384907@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907/commits/ba8ec9a36d0f210d5aa1ec81ce18767a2a54f75d
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcpat/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcpat/package.nix

diff --git a/pkgs/by-name/mc/mcpat/package.nix b/pkgs/by-name/mc/mcpat/package.nix
new file mode 100644
index 000000000000..074a01a8a14c
--- /dev/null
+++ b/pkgs/by-name/mc/mcpat/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mcpat";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "HewlettPackard";
+    repo = "mcpat";
+    tag = "v${version}";
+    hash = "sha256-sr7H2vBOTyI59d3itVNqRVy1fR/83ZrTGl5s4I+g0Tw=";
+  };
+
+  postPatch = ''
+    substituteInPlace mcpat.mk \
+      --replace-fail "CXX = g++ -m32" "CXX ?= g++" \
+      --replace-fail "CC  = gcc -m32" "CC  ?= gcc"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    substituteInPlace mcpat.mk \
+      --replace-fail "-msse2 -mfpmath=sse" ""
+  '';
+
+  makeFlags = [
+    "-f"
+    "makefile"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -T mcpat "$out/bin/mcpat"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Integrated power, area, and timing modeling framework for multicore and manycore architectures";
+    homepage = "http://www.hpl.hp.com/research/mcpat/";
+    changelog = "https://github.com/HewlettPackard/mcpat/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hakan-demirli ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mcpat";
+  };
+}
