From: "acpuchades" <59510094+acpuchades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plink-ng2: init at 2.0.0-a.6.12
Date: Sat, 26 Apr 2025 13:47:43 +0000
Message-ID: <402038.patch.b3fd2b0d278a@nixpkgs.nixlore.dev>
In-Reply-To: <402038@nixpkgs.nixlore.dev>
References: <402038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402038/commits/b3fd2b0d278a81fa6533c521fda5679e536cfcca
X-GitHub-Login: acpuchades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plink-ng2/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pl/plink-ng2/package.nix

diff --git a/pkgs/by-name/pl/plink-ng2/package.nix b/pkgs/by-name/pl/plink-ng2/package.nix
new file mode 100644
index 000000000000..ee08e1deb400
--- /dev/null
+++ b/pkgs/by-name/pl/plink-ng2/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zlib,
+  blas,
+  lapack,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "plink-ng2";
+  version = "2.0.0-a.6.12";
+
+  src = fetchFromGitHub {
+    owner = "chrchang";
+    repo = "plink-ng";
+    tag = "v${version}";
+    hash = "sha256-HtWaZQL+z/28lH+VclRbwiDWJpyDQ47VO6mOqNaFQwI=";
+  };
+
+  buildInputs =
+    [ zlib ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      blas
+      lapack
+    ];
+
+  preBuild =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeFlagsArray+=(
+        CXXFLAGS="-framework Accelerate -Wno-unused-command-line-argument"
+        ZLIB=-lz
+      )
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      makeFlagsArray+=(
+        BLASFLAGS="-lblas -lcblas -llapack"
+        ZLIB=-lz
+      )
+    '';
+
+  sourceRoot = "${src.name}/2.0/build_dynamic";
+  makefile = "Makefile";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 plink2 $out/bin/plink2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Whole genome association analysis toolset";
+    homepage = "https://www.cog-genomics.org/plink2";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    mainProgram = "plink2";
+    maintainers = with lib.maintainers; [ acpuchades ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
