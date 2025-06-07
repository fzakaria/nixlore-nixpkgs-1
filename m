From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed: 2024.02.22 -> 2025.03.02
Date: Sat, 07 Jun 2025 04:22:32 +0000
Message-ID: <414637.patch.10606ff13f72@nixpkgs.nixlore.dev>
In-Reply-To: <414637@nixpkgs.nixlore.dev>
References: <414637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414637/commits/10606ff13f72772a40767c9046f2b8e0242a8ffe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/intelxed/xed/compare/v2024.02.22...v2025.03.02
---
 pkgs/by-name/xe/xed/package.nix | 68 +++++++++++++++++++++++++--------
 1 file changed, 52 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
index 1bb99548bb5e..a880dbb718e2 100644
--- a/pkgs/by-name/xe/xed/package.nix
+++ b/pkgs/by-name/xe/xed/package.nix
@@ -4,56 +4,92 @@
   fetchFromGitHub,
   python3Packages,
   llvmPackages,
+  installShellFiles,
+  nix-update-script,
 }:
 
 let
   # mbuild is a custom build system used only to build xed
   mbuild = python3Packages.buildPythonPackage rec {
     pname = "mbuild";
-    version = "2022.07.28";
+    version = "2024.11.04";
 
     src = fetchFromGitHub {
       owner = "intelxed";
       repo = "mbuild";
-      rev = "v${version}";
-      sha256 = "sha256-nVHHiaPbf+b+RntjUGjLLGS53e6c+seXIBx7AcTtiWU=";
+      tag = "v${version}";
+      hash = "sha256-iQVykBG3tEPxI1HmqBkvO1q+K8vi64qBfVC63/rcTOk=";
+    };
+
+    meta = {
+      description = "Python-based build system used for building XED";
+      homepage = "https://github.com/intelxed/mbuild";
+      license = lib.licenses.asl20;
     };
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xed";
-  version = "2024.02.22";
+  version = "2025.03.02";
 
   src = fetchFromGitHub {
     owner = "intelxed";
     repo = "xed";
-    rev = "v${version}";
-    sha256 = "sha256-LF4iJ1/Z3OifCiir/kU3ufZqtiRLeaJeAwuBqP2BCF4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-shQYgbUC06+x+3TNdOJA6y6Wea/8lqexkgBWk3AOOMA=";
   };
 
+  postPatch = ''
+    patchShebangs mfile.py
+  '';
+
   nativeBuildInputs = [
     mbuild
+    installShellFiles
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.bintools ];
 
   buildPhase = ''
-    patchShebangs mfile.py
+    runHook preBuild
 
     # this will build, test and install
     ./mfile.py test --prefix $out
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
     ./mfile.py examples
-    mkdir -p $out/bin
-    cp ./obj/wkit/examples/obj/xed $out/bin/
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin obj/wkit/examples/obj/xed
+
+    runHook postInstall
   '';
 
-  dontInstall = true; # already installed during buildPhase
+  passthru = {
+    inherit mbuild;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "mbuild"
+      ];
+    };
+  };
 
-  meta = with lib; {
+  meta = {
     broken = stdenv.hostPlatform.isAarch64;
     description = "Intel X86 Encoder Decoder (Intel XED)";
     homepage = "https://intelxed.github.io/";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ arturcygan ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ arturcygan ];
   };
-}
+})
