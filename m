From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepvariant: init at 1.8.0
Date: Wed, 16 Apr 2025 22:24:42 +0000
Message-ID: <399325.patch.b8a922baaa0f@nixpkgs.nixlore.dev>
In-Reply-To: <399325@nixpkgs.nixlore.dev>
References: <399325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399325/commits/b8a922baaa0f5f19c3541fe7ece89af095774521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexis Praga <alexis@praga.dev>
---
 pkgs/by-name/de/deepvariant/package.nix | 27 +++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/de/deepvariant/package.nix

diff --git a/pkgs/by-name/de/deepvariant/package.nix b/pkgs/by-name/de/deepvariant/package.nix
new file mode 100644
index 000000000000..78058d80fc2b
--- /dev/null
+++ b/pkgs/by-name/de/deepvariant/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deepvariant";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "deepvariant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C8oztrgvBpuI4G1ZFO6yPhb7/HDTJDnplab6ZFOK2SM=";
+  };
+
+  meta = {
+    description = "Analysis pipeline that uses a deep neural network to call genetic variants from next-generation DNA sequencing data";
+    homepage = "https://github.com/google/deepvariant";
+    changelog = "https://github.com/google/deepvariant/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "deepvariant";
+    platforms = lib.platforms.all;
+  };
+})
