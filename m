From: "ozwaldorf" <self@ossian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgx-dcap-default-qpl: init at version 1.21
Date: Thu, 29 Aug 2024 23:30:30 +0000
Message-ID: <338278.patch.a0c1892fc4db@nixpkgs.nixlore.dev>
In-Reply-To: <338278@nixpkgs.nixlore.dev>
References: <338278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338278/commits/a0c1892fc4db2102ef51f70c9954d71e3c2bd002
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sg/sgx-dcap-default-qpl/package.nix       | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix

diff --git a/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix b/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix
new file mode 100644
index 000000000000..853d89707ab5
--- /dev/null
+++ b/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  curl,
+  openssl,
+  boost,
+  sgx-sdk,
+}:
+stdenv.mkDerivation rec {
+  pname = "sgx-dcap-default-qpl";
+  version = "1.21";
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "SGXDataCenterAttestationPrimitives";
+    tag = "dcap_${version}_reproducible";
+    hash = "sha256-2ZMu9F46yR4KmTV8Os3fcjgF1uoXxBT50aLx72Ri/WY=";
+    fetchSubmodules = true;
+  };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    curl
+    openssl
+    boost
+    sgx-sdk
+  ];
+  outputs = [ "out" ];
+  preBuild = ''
+    source ${sgx-sdk}/sgxsdk/environment
+  '';
+  makeFlags = [
+    "-C QuoteGeneration"
+    "qpl_wrapper"
+  ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mv QuoteGeneration/build/linux/* $out/lib
+    ln -s $out/lib/libdcap_quoteprov.so $out/lib/libdcap_quoteprov.so.1
+    ln -s $out/lib/libsgx_default_qcnl_wrapper.so $out/lib/libsgx_default_qcnl_wrapper.so.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Intel(R) Software Guard Extensions Data Center Attestation Primitives (Intel(R) SGX DCAP) Quote Generation Library";
+    homepage = "https://github.com/intel/SGXDataCenterAttestationPrimitives";
+    maintainers = [ lib.maintainers.ozwaldorf ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.bsd3;
+  };
+}
