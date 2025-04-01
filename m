From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] intelrdfpmathlib: init at 20U3
Date: Tue, 01 Apr 2025 16:03:04 +0000
Message-ID: <395216.patch.ff534ad3fbf9@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216/commits/ff534ad3fbf9872c08b3eeaf08b651cc21ed833f
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelrdfpmathlib/package.nix | 34 ++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/in/intelrdfpmathlib/package.nix

diff --git a/pkgs/by-name/in/intelrdfpmathlib/package.nix b/pkgs/by-name/in/intelrdfpmathlib/package.nix
new file mode 100644
index 000000000000..49ab37f9db55
--- /dev/null
+++ b/pkgs/by-name/in/intelrdfpmathlib/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  fetchurl,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "IntelRDFPMathLib";
+  version = "20U3";
+
+  src = fetchurl {
+    url = "http://www.netlib.org/misc/intel/IntelRDFPMathLib${finalAttrs.version}.tar.gz";
+    hash = "sha256-E/aSSy7XHfmxN6ffmHBqDcw7Q8KDoOMvi26tykMFE2o=";
+  };
+  sourceRoot = "LIBRARY";
+
+  patches = [
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/intelrdfpmath/-/raw/042b4056499b0e60e67bd9a19fb641f898e72d9f/debian/patches/debian-arches.patch";
+      stripLen = 1;
+      hash = "sha256-wCwAyXUmWY4XzzI0OeqKILdq9CI0mn5v2/gu8b57pR4=";
+    })
+  ];
+
+  installPhase = ''
+    install -D -t $out/lib *.a
+    install -D -t $out/include src/bid_conf.h
+    install -D -t $out/include src/bid_functions.h
+  '';
+
+  meta = {
+    description = "Intel Decimal Floating-Point Math Library";
+  };
+})
