From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasm-bindgen-cli_0_2_99: init at 0.2.99
Date: Mon, 26 May 2025 12:06:48 +0000
Message-ID: <411095.patch.c6d1d4dd2cd4@nixpkgs.nixlore.dev>
In-Reply-To: <411095@nixpkgs.nixlore.dev>
References: <411095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411095/commits/c6d1d4dd2cd4f359770310e342124aca57299b7b
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for teleport_18
---
 .../wa/wasm-bindgen-cli_0_2_99/package.nix    | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_99/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_99/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_99/package.nix
new file mode 100644
index 000000000000..59a40d35f557
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_99/package.nix
@@ -0,0 +1,19 @@
+{
+  buildWasmBindgenCli,
+  fetchCrate,
+  rustPlatform,
+}:
+
+buildWasmBindgenCli rec {
+  src = fetchCrate {
+    pname = "wasm-bindgen-cli";
+    version = "0.2.99";
+    hash = "sha256-1AN2E9t/lZhbXdVznhTcniy+7ZzlaEp/gwLEAucs6EA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-HGcqXb2vt6nAvPXBZOJn7nogjIoAgXno2OJBE1trHpc=";
+  };
+}
