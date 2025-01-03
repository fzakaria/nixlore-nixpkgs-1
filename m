From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add cargo-3ds to nixpkgs
Date: Fri, 03 Jan 2025 15:03:18 +0000
Message-ID: <370634.patch.542c1f56ddc8@nixpkgs.nixlore.dev>
In-Reply-To: <370634@nixpkgs.nixlore.dev>
References: <370634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370634/commits/542c1f56ddc858f3777524d65fa715c211f7dd11
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-3ds/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-3ds/package.nix

diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
new file mode 100644
index 000000000000..2d247be5031a
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-3ds/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-3ds";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "rust3ds";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-G1XSpvE94gcamvyKKzGZgj5QSwkBNbYWYdZ17ScwW90=";
+  };
+
+  cargoHash = "sha256-Gt8TJ6VTvpqtpQuD4WYN45/gccfgnw13sKeMqHboTm8=";
+
+  # Integration tests do not run in Nix build environment due to needing to
+  # create and build Cargo workspaces.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Cargo command to work with Nintendo 3DS project binaries. Based on cargo-psp.";
+    homepage = "https://github.com/rust3ds/cargo-3ds";
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ l1npengtul ];
+  };
+}
