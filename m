From: "dflores1" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bustools: init at 0.44.0
Date: Wed, 09 Oct 2024 19:39:15 +0000
Message-ID: <347583.patch.6ed2375487a7@nixpkgs.nixlore.dev>
In-Reply-To: <347583@nixpkgs.nixlore.dev>
References: <347583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347583/commits/6ed2375487a77f2906172e1aef5989f66cf82a42
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bustools/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/bu/bustools/package.nix

diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
new file mode 100644
index 000000000000..08428e56350c
--- /dev/null
+++ b/pkgs/by-name/bu/bustools/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  testers,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bustools";
+  version = "0.44.0";
+
+  src = fetchFromGitHub {
+    owner = "BUStools";
+    repo = "bustools";
+    rev = "v${version}";
+    sha256 = "sha256-chdHwwnhHFGJLu4KZmFJp3SZ26GFnbelm3Qz0yeKoBs=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ zlib ];
+
+  passthru.tests.version = testers.testVersion {
+    command = "bustools version";
+  };
+
+  meta = {
+    description = "bustools is a program for manipulating BUS files for single cell RNA-Seq datasets";
+    longDescription = ''
+      bustools is a program for manipulating BUS files for single cell RNA-Seq datasets. It can be used to error correct barcodes, collapse UMIs, produce gene count or transcript compatibility count matrices, and is useful for many other tasks. It is also part of the kallisto | bustools workflow for pre-processing single-cell RNA-seq data.
+    '';
+    homepage = "https://www.kallistobus.tools/";
+    downloadPage = "https://bustools.github.io/download";
+    changelog = "https://github.com/BUStools/bustools/releases/tag/v${version}";
+    maintainers = [ lib.maintainers.dflores ];
+    license = lib.licenses.bsd2;
+    mainProgram = "bustools";
+    platforms = lib.platforms.unix;
+  };
+}
