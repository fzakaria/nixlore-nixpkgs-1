From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include Tetragon in nixpkgs
Date: Fri, 02 Feb 2024 11:03:47 +0000
Message-ID: <285777.patch.7e8b60d01515@nixpkgs.nixlore.dev>
In-Reply-To: <285777@nixpkgs.nixlore.dev>
References: <285777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285777/commits/7e8b60d015155c4bb8d95cb07416ce1decf8e536
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 pkgs/tools/security/tetragon/default.nix | 49 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/security/tetragon/default.nix

diff --git a/pkgs/tools/security/tetragon/default.nix b/pkgs/tools/security/tetragon/default.nix
new file mode 100644
index 000000000000..484322ec539b
--- /dev/null
+++ b/pkgs/tools/security/tetragon/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, go, llvm_16, clang_16, bash }:
+let
+  srcPath = "install/linux-tarball";
+in
+stdenv.mkDerivation rec {
+  name = "tetragon";
+  version = "v0.11.0";
+
+  buildInputs = [pkg-config go llvm_16 clang_16];
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "tetragon";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-KOR5MMRnhrlcMPqRjzjSJXvitiZQ8/tlxEnBiQG2x/Q=";
+  };
+
+  buildPhase = ''
+    export HOME=$TMP
+    export LOCAL_CLANG=1
+    export LOCAL_CLANG_FORMAT=1
+    make tetragon
+    make tetragon-operator
+    make tetra
+    NIX_CFLAGS_COMPILE="-fno-stack-protector -Qunused-arguments" make tetragon-bpf
+  '';
+
+  postPatch = ''
+    substituteInPlace bpf/Makefile --replace '/bin/bash' '${bash}/bin/bash'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mkdir -p $out/lib/tetragon
+    sed -i "s+/usr/local/+$out/+g" ${srcPath}/usr/local/lib/tetragon/tetragon.conf.d/bpf-lib
+    cp -n -r ${srcPath}/usr/local/lib/tetragon/tetragon.conf.d/ $out/lib/tetragon/
+    cp -n -r ./bpf/objs $out/lib/tetragon/bpf
+    mkdir -p $out/lib/tetragon/tetragon.tp.d/
+    install -m755 -D ./tetra $out/bin/tetra
+    install -m755 -D ./tetragon $out/bin/tetragon
+  '';
+
+  meta = with lib; {
+    description = "Tetragon policy client.";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e241c19a712f..a88e9fff513a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2094,6 +2094,8 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudio CoreGraphics Foundation IOKit MediaPlayer Security;
   };
 
+  tetragon = callPackage ../tools/security/tetragon { };
+
   tfk8s = callPackage ../tools/misc/tfk8s { };
 
   thumbs = callPackage ../tools/misc/thumbs { };
