From: "Peefy" <xpf6677@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create package.nix for KCL programming language
Date: Sun, 07 Apr 2024 07:33:30 +0000
Message-ID: <302280.patch.6fddfae482a0@nixpkgs.nixlore.dev>
In-Reply-To: <302280@nixpkgs.nixlore.dev>
References: <302280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302280/commits/6fddfae482a0b0cb2758b013ad3d1e1f64661763
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/kcl/package.nix | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/so/kcl/package.nix

diff --git a/pkgs/by-name/so/kcl/package.nix b/pkgs/by-name/so/kcl/package.nix
new file mode 100644
index 000000000000..2fa956846619
--- /dev/null
+++ b/pkgs/by-name/so/kcl/package.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "kcl";
+  version = "0.8.4";
+
+  src = if stdenv.isDarwin && stdenv.isAarch64 then fetchurl {
+    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-darwin-arm64.tar.gz";
+    sha256 = "830c5cd7e0dd500c777a26d87924472589d389b8d61c936e6d67df85046fe2de";
+  } else if stdenv.isDarwin && stdenv.isx86_64 then fetchurl {
+    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-darwin-amd64.tar.gz";
+    sha256 = "4cca464d25df170f1679e1b5bd72cba886a9e5659f3af624953a132d11625378";
+  } else if stdenv.isLinux && stdenv.isAarch64 then fetchurl {
+    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-linux-arm64.tar.gz";
+    sha256 = "0f489d2a85c041a36c804cc1026bb5d705059067bdfc895bc288a2293cf87ca0";
+  } else if stdenv.isLinux && stdenv.isx86_64 then fetchurl {
+    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-linux-amd64.tar.gz";
+    sha256 = "9a86ef943ca7df1a21801fb91be8092d04835d1d555c146da89c1149d33a4c42";
+  } else throw "Unsupported platform";
+
+  unpackPhase = "tar -xzf $src";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp kcl $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "KCL Command Line Interface";
+    homepage = "https://github.com/kcl-lang/kcl";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kcl-lang ];
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+}
