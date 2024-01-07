From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neural-amp-modeler-lv2: init at 0.1.3
Date: Sun, 07 Jan 2024 03:35:00 +0000
Message-ID: <279284.patch.bb61278fd0a2@nixpkgs.nixlore.dev>
In-Reply-To: <279284@nixpkgs.nixlore.dev>
References: <279284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279284/commits/bb61278fd0a20201777c9e0993d830dba9c6e162
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/neural-amp-modeler-lv2/package.nix     | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix

diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
new file mode 100644
index 000000000000..a414dc2e65d4
--- /dev/null
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neural-amp-modeler-lv2";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "mikeoliphant";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-sRZngmivNvSWcjkIqcqjjaIgXFH8aMq+/caNroXmzIk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    maintainers = [ lib.maintainers.viraptor ];
+    description = "Neural Amp Modeler LV2 plugin implementation";
+    homepage = finalAttrs.src.meta.homepage;
+    license = [ lib.licenses.gpl3 ];
+  };
+})
