From: "ozwaldorf" <self@ossian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortanix-sgx-tools: init at 0.5.1
Date: Thu, 29 Aug 2024 23:57:25 +0000
Message-ID: <338280.patch.f037bfbe0bc7@nixpkgs.nixlore.dev>
In-Reply-To: <338280@nixpkgs.nixlore.dev>
References: <338280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338280/commits/f037bfbe0bc7c29b68855aad6ade8c55688a4f04
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fo/fortanix-sgx-tools/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fo/fortanix-sgx-tools/package.nix

diff --git a/pkgs/by-name/fo/fortanix-sgx-tools/package.nix b/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
new file mode 100644
index 000000000000..138b07aa255a
--- /dev/null
+++ b/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  pkg-config,
+  openssl_3,
+  protobuf,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "fortanix-sgx-tools";
+  version = "0.5.1";
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+  buildInputs = [ openssl_3 ];
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-F0lZG1neAPVvyOxUtDPv0t7o+ZC+aQRtpFeq55QwcmE=";
+  };
+  cargoHash = "sha256-jYfsmPwhvt+ccUr4Vwq5q1YzNlxA+Vnpxd4KpWZrYo8=";
+  meta = {
+    description = "Tools for building and running enclaves for the Fortanix SGX ABI";
+    homepage = "https://github.com/fortanix/rust-sgx";
+    maintainers = [ lib.maintainers.ozwaldorf ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.mpl20;
+  };
+}
