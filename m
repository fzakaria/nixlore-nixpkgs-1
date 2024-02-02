From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tetragon: init at 0.11.0
Date: Fri, 02 Feb 2024 12:48:41 +0000
Message-ID: <285793.patch.03c0dbc62cd6@nixpkgs.nixlore.dev>
In-Reply-To: <285793@nixpkgs.nixlore.dev>
References: <285793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285793/commits/03c0dbc62cd6f985990505b714f993bc89beac48
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 pkgs/by-name/te/tetragon/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/te/tetragon/package.nix

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
new file mode 100644
index 000000000000..21dff061be89
--- /dev/null
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, go
+, llvm_16
+, clang_16
+, bash
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tetragon";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "tetragon";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-KOR5MMRnhrlcMPqRjzjSJXvitiZQ8/tlxEnBiQG2x/Q=";
+  };  
+
+  buildInputs = [
+    clang_16
+    go
+    llvm_16
+    pkg-config
+  ];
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
+    sed -i "s+/usr/local/+$out/+g" install/linux-tarball/usr/local/lib/tetragon/tetragon.conf.d/bpf-lib
+    cp -n -r install/linux-tarball/usr/local/lib/tetragon/tetragon.conf.d/ $out/lib/tetragon/
+    cp -n -r ./bpf/objs $out/lib/tetragon/bpf
+    mkdir -p $out/lib/tetragon/tetragon.tp.d/
+    install -m755 -D ./tetra $out/bin/tetra
+    install -m755 -D ./tetragon $out/bin/tetragon
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/cilium/tetragon";
+    description = "Real-time, eBPF-based Security Observability and Runtime Enforcement tool";
+    mainProgram = "tetragon";
+    maintainers = with maintainers; [ gangaram ];
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = {
+      url = "https://github.com/cilium/tetragon/blob/main/LICENSE";
+    };
+  };
+})
+
