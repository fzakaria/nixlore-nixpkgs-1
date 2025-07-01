From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] strain: init at 0.1.4
Date: Tue, 01 Jul 2025 11:40:43 +0000
Message-ID: <421472.patch.92b04c99bb1d@nixpkgs.nixlore.dev>
In-Reply-To: <421472@nixpkgs.nixlore.dev>
References: <421472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421472/commits/92b04c99bb1d073b6872a63eae828d1c71dd00a6
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strain/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/st/strain/package.nix

diff --git a/pkgs/by-name/st/strain/package.nix b/pkgs/by-name/st/strain/package.nix
new file mode 100644
index 000000000000..0e5dc1d2269d
--- /dev/null
+++ b/pkgs/by-name/st/strain/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  gmp,
+  mpfr,
+  libmpc,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "strain";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "JacoMalan1";
+    repo = "strain";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-fZGCR8OODedgH3upUsqtNVuvMnoPhehS/vUmu1vMdzM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-lbjPJzsNZSna5fcO6Vgf0+z3V6kPcNZqOgFFBfMFzpU=";
+
+  buildInputs = [
+    gmp
+    mpfr
+    libmpc
+  ];
+
+  meta = {
+    description = "Lightweight CPU stress-testing utility written in Rust";
+    homepage = "https://github.com/JacoMalan1/strain";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      JacoMalan1
+    ];
+    mainProgram = "strain";
+  };
+})
