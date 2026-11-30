From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] tinyasr: init at 0-unstable-2026-11-25
Date: Mon, 30 Nov 2026 02:27:36 +0000
Message-ID: <595331.patch.1aba5977d071@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/1aba5977d07172fe5e7de9ca2e66789c86ce5db0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyasr/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinyasr/package.nix

diff --git a/pkgs/by-name/ti/tinyasr/package.nix b/pkgs/by-name/ti/tinyasr/package.nix
new file mode 100644
index 000000000000..bacba537a6b0
--- /dev/null
+++ b/pkgs/by-name/ti/tinyasr/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tinyasr";
+  version = "0-unstable-2026-11-25";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dkaraush";
+    repo = "tinyasr";
+    rev = "e034289132667fa8e87dd8d474a4dc59d447b2dc";
+    hash = "sha256-7dLdnG+XDUqfY5zned139Jk80sMcl0VduXx1MCyRYwc=";
+  };
+
+  # package has no dependencies
+  cargoVendorDir = "vendor";
+
+  postPatch = ''
+    substituteInPlace ./Cargo.toml \
+      --replace-fail 'crate-type = ["rlib", "staticlib"]' \
+                     'crate-type = ["cdylib"]'
+  '';
+
+  postInstall = ''
+    install -Dm644 include/tinyasr.h -t "$out/include/tinyasr"
+  '';
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  buildFeatures = [ "c-api" ];
+
+  meta = {
+    description = "Tiny Automatic Speech Recognition library";
+    homepage = "https://github.com/dkaraush/tinyasr";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+})
