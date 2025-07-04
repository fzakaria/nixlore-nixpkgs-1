From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] star: move derivation to rna-star directory
Date: Fri, 04 Jul 2025 03:09:19 +0000
Message-ID: <422265.patch.8c4836e118bd@nixpkgs.nixlore.dev>
In-Reply-To: <422265@nixpkgs.nixlore.dev>
References: <422265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422265/commits/8c4836e118bda23118e7be791d0aa65215f63be4
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cameron Smith <cameron.ray.smith@gmail.com>
---
 pkgs/by-name/rn/rna-star/package.nix | 74 ++++++++++++++++++++++++++++
 pkgs/by-name/st/star/package.nix     | 74 ----------------------------
 2 files changed, 74 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/rn/rna-star/package.nix
 delete mode 100644 pkgs/by-name/st/star/package.nix

diff --git a/pkgs/by-name/rn/rna-star/package.nix b/pkgs/by-name/rn/rna-star/package.nix
new file mode 100644
index 000000000000..de1df1bc4ef6
--- /dev/null
+++ b/pkgs/by-name/rn/rna-star/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xxd,
+  zlib,
+  llvmPackages,
+  star,
+  testers,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "star";
+  version = "2.7.11b";
+
+  src = fetchFromGitHub {
+    repo = "STAR";
+    owner = "alexdobin";
+    rev = version;
+    sha256 = "sha256-4EoS9NOKUwfr6TDdjAqr4wGS9cqVX5GYptiOCQpmg9c=";
+  };
+
+  sourceRoot = "${src.name}/source";
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "-std=c++11" "-std=c++14"
+  '';
+
+  nativeBuildInputs = [ xxd ];
+
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [ "CXXFLAGS_SIMD=" ];
+
+  preBuild = lib.optionalString stdenv.isDarwin ''
+    export CXXFLAGS="$CXXFLAGS -DSHM_NORESERVE=0"
+  '';
+
+  buildFlags = [
+    "STAR"
+    "STARlong"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D STAR STARlong -t $out/bin
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = star;
+    command = "STAR --version";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Spliced Transcripts Alignment to a Reference";
+    longDescription = ''
+      STAR (Spliced Transcripts Alignment to a Reference) is a fast RNA-seq
+      read mapper, with support for splice-junction and fusion read detection.
+    '';
+    homepage = "https://github.com/alexdobin/STAR";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      arcadio
+      cameronraysmith
+    ];
+  };
+}
diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
deleted file mode 100644
index de1df1bc4ef6..000000000000
--- a/pkgs/by-name/st/star/package.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  xxd,
-  zlib,
-  llvmPackages,
-  star,
-  testers,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "star";
-  version = "2.7.11b";
-
-  src = fetchFromGitHub {
-    repo = "STAR";
-    owner = "alexdobin";
-    rev = version;
-    sha256 = "sha256-4EoS9NOKUwfr6TDdjAqr4wGS9cqVX5GYptiOCQpmg9c=";
-  };
-
-  sourceRoot = "${src.name}/source";
-
-  postPatch = ''
-    substituteInPlace Makefile --replace-fail "-std=c++11" "-std=c++14"
-  '';
-
-  nativeBuildInputs = [ xxd ];
-
-  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [ "CXXFLAGS_SIMD=" ];
-
-  preBuild = lib.optionalString stdenv.isDarwin ''
-    export CXXFLAGS="$CXXFLAGS -DSHM_NORESERVE=0"
-  '';
-
-  buildFlags = [
-    "STAR"
-    "STARlong"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D STAR STARlong -t $out/bin
-    runHook postInstall
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = star;
-    command = "STAR --version";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Spliced Transcripts Alignment to a Reference";
-    longDescription = ''
-      STAR (Spliced Transcripts Alignment to a Reference) is a fast RNA-seq
-      read mapper, with support for splice-junction and fusion read detection.
-    '';
-    homepage = "https://github.com/alexdobin/STAR";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      arcadio
-      cameronraysmith
-    ];
-  };
-}
