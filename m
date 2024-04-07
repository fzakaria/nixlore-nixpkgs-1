From: "Peefy" <xpf6677@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create package.nix for KCL programming language server
Date: Sun, 07 Apr 2024 07:40:20 +0000
Message-ID: <302286.patch.672c9691963d@nixpkgs.nixlore.dev>
In-Reply-To: <302286@nixpkgs.nixlore.dev>
References: <302286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302286/commits/672c9691963dfff7913ce204efd15041f52d3fd9
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl-lsp/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/kc/kcl-lsp/package.nix

diff --git a/pkgs/by-name/kc/kcl-lsp/package.nix b/pkgs/by-name/kc/kcl-lsp/package.nix
new file mode 100644
index 000000000000..82b4f1b1eb42
--- /dev/null
+++ b/pkgs/by-name/kc/kcl-lsp/package.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "kcl-lsp";
+  version = "0.8.3";
+
+  src = if stdenv.isDarwin && stdenv.isx86_64 then fetchurl {
+    url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-darwin-amd64.tar.gz";
+    sha256 = "f1825109c6ab9f54c7559fc1dc706a773aa5f675bc16ef0b0fc68fa8be0378d0";
+  } else if stdenv.isDarwin && stdenv.isAarch64 then fetchurl {
+    url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-darwin-arm64.tar.gz";
+    sha256 = "6204aa3659f87b618e08c60bab6c05c238aab20daa4f2fcc6b4c9b7160725a6e";
+  } else if stdenv.isLinux && stdenv.isx86_64 then fetchurl {
+    url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-linux-amd64.tar.gz";
+    sha256 = "52f49026a7767388ffa6147138d770314e1554ec437619abcde6f3bd0a1a1563";
+  } else if stdenv.isLinux && stdenv.isAarch64 then fetchurl {
+    url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-linux-arm64.tar.gz";
+    sha256 = "49698899fdce62f6806d8c11402cd10ea86e35762baae7283e5f5338dbb0bd58";
+  } else throw "Unsupported platform";
+
+  unpackPhase = "tar -xzf $src";
+
+  installPhase = ''
+    mkdir -p $out/libexec
+    cp -R * $out/libexec
+    mkdir -p $out/bin
+    cp $out/libexec/bin/kcl-language-server $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "A constraint-based record & functional language mainly used in configuration and policy scenarios.";
+    homepage = "https://kcl-lang.io";
+    license = licenses.asl20; # Apache License 2.0
+    maintainers = with maintainers; [ kcl-lang ];
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+}
