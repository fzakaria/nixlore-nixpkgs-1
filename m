From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] tinylid: init at 0-unstable-2026-12-07
Date: Mon, 30 Nov 2026 02:27:37 +0000
Message-ID: <595331.patch.a32aebf25bfc@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/a32aebf25bfcdd736101af12c178db091c144346
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinylid/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinylid/package.nix

diff --git a/pkgs/by-name/ti/tinylid/package.nix b/pkgs/by-name/ti/tinylid/package.nix
new file mode 100644
index 000000000000..9fbf289e6976
--- /dev/null
+++ b/pkgs/by-name/ti/tinylid/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tinylid";
+  version = "0-unstable-2026-12-07";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dkaraush";
+    repo = "tinylid";
+    rev = "3aa39d3ffd3fd25c15be35de1fbc8c2646fef238";
+    hash = "sha256-qupyAvjyPm8nNuYjn3e++Zv+QmTaJyYWiPzVYASjgwI=";
+  };
+
+  cargoHash = "sha256-Uu6hC8oA/a5XL8Vwkbe3irgTAtjz9EVKoO84k+1PpDE=";
+
+  postPatch = ''
+    substituteInPlace ./Cargo.toml \
+      --replace-fail 'crate-type = ["rlib"]' \
+                     'crate-type = ["cdylib"]'
+  '';
+
+  postInstall = ''
+    install -Dm644 include/tinylid.h -t "$out/include/tinylid"
+  '';
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  buildFeatures = [ "c-api" ];
+
+  meta = {
+    description = "Tiny Language Identification from audio speech for 58 languages";
+    homepage = "https://github.com/dkaraush/tinylid";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+})
