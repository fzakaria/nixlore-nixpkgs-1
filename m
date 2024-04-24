From: "peefy" <xpf6677@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl-lsp: init at 0.8.3
Date: Wed, 24 Apr 2024 14:02:13 +0000
Message-ID: <306538.patch.43143f2855dc@nixpkgs.nixlore.dev>
In-Reply-To: <306538@nixpkgs.nixlore.dev>
References: <306538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306538/commits/43143f2855dc56d77d590a0a1289cd9dbd0ab1eb
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: peefy <xpf6677@163.com>
---
 pkgs/by-name/kc/kcl-lsp/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/kc/kcl-lsp/package.nix

diff --git a/pkgs/by-name/kc/kcl-lsp/package.nix b/pkgs/by-name/kc/kcl-lsp/package.nix
new file mode 100644
index 000000000000..1b6efb78efaa
--- /dev/null
+++ b/pkgs/by-name/kc/kcl-lsp/package.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "kcl-lsp";
+  version = "0.8.3";
+
+  src = if stdenv.isDarwin then
+    if stdenv.isAarch64 then
+      fetchurl {
+        url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-darwin-arm64.tar.gz";
+        sha256 = "6204aa3659f87b618e08c60bab6c05c238aab20daa4f2fcc6b4c9b7160725a6e";
+      }
+    else
+      fetchurl {
+        url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-darwin-amd64.tar.gz";
+        sha256 = "f1825109c6ab9f54c7559fc1dc706a773aa5f675bc16ef0b0fc68fa8be0378d0";
+      }
+  else if stdenv.isLinux then
+    if stdenv.isAarch64 then
+      fetchurl {
+        url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-linux-arm64.tar.gz";
+        sha256 = "49698899fdce62f6806d8c11402cd10ea86e35762baae7283e5f5338dbb0bd58";
+      }
+    else
+      fetchurl {
+        url = "https://github.com/kcl-lang/kcl/releases/download/v${version}/kclvm-v${version}-linux-amd64.tar.gz";
+        sha256 = "52f49026a7767388ffa6147138d770314e1554ec437619abcde6f3bd0a1a1563";
+      }
+  else
+    throw "Unsupported system type";
+
+  dontBuild = true;
+
+  unpackPhase = "tar -xzf $src";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp kclvm/bin/kcl-language-server $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "A language server for KCL programming language";
+    homepage = "https://github.com/kcl-lang/kcl";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ peefy ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
