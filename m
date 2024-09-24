From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] move psl-make-dafsa its own package
Date: Tue, 24 Sep 2024 13:05:53 +0000
Message-ID: <344209.patch.05b8c6c1afe6@nixpkgs.nixlore.dev>
In-Reply-To: <344209@nixpkgs.nixlore.dev>
References: <344209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344209/commits/05b8c6c1afe653a01596d04c26339a337793fbf8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psl-make-dafsa/package.nix | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ps/psl-make-dafsa/package.nix

diff --git a/pkgs/by-name/ps/psl-make-dafsa/package.nix b/pkgs/by-name/ps/psl-make-dafsa/package.nix
new file mode 100644
index 000000000000..0699ad4f8fd7
--- /dev/null
+++ b/pkgs/by-name/ps/psl-make-dafsa/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  libpsl,
+  lzip,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "psl-make-dafsa";
+  version = "0.21.5";
+
+  inherit (libpsl) src;
+
+  buildInputs = [ python3 ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  installPhase = ''
+    install -m755 -D src/psl-make-dafsa $out/bin/psl-make-dafsa
+    install -m644 -D src/psl-make-dafsa.1 $out/share/man/man1/psl-make-dafsa.1
+  '';
+
+  nativeBuildInputs = [ lzip ];
+
+  meta = with lib; {
+    description = "Generate a compact and optimized DAFSA from a Public Suffix List";
+    homepage = "https://rockdaboot.github.io/libpsl/";
+    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${version}/NEWS";
+    license = licenses.mit;
+    maintainers = [ maintainers.c0bw3b ];
+    mainProgram = "psl";
+    platforms = platforms.unix ++ platforms.windows;
+  };
+}
