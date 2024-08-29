From: "ozwaldorf" <self@ossian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgxs-tools: init at version 0.8.6
Date: Thu, 29 Aug 2024 23:58:05 +0000
Message-ID: <338282.patch.3e332e4f1035@nixpkgs.nixlore.dev>
In-Reply-To: <338282@nixpkgs.nixlore.dev>
References: <338282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338282/commits/3e332e4f103526fc46ee77dbd3295195e249478b
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgxs-tools/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sg/sgxs-tools/package.nix

diff --git a/pkgs/by-name/sg/sgxs-tools/package.nix b/pkgs/by-name/sg/sgxs-tools/package.nix
new file mode 100644
index 000000000000..1364c2ac0689
--- /dev/null
+++ b/pkgs/by-name/sg/sgxs-tools/package.nix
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
+  pname = "sgxs-tools";
+  version = "0.8.6";
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+  buildInputs = [ openssl_3 ];
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-24lUhi4IPv+asM51/BfufkOUYVellXoXsbWXWN/zoBw=";
+  };
+  cargoHash = "sha256-vtuOCLo7qBOfqMynykqf9folmlETx3or35+CuTurh3s=";
+  meta = {
+    description = "Utilities for working with the SGX stream format";
+    homepage = "https://github.com/fortanix/rust-sgx";
+    maintainers = [ lib.maintainers.ozwaldorf ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.mpl20;
+  };
+}
