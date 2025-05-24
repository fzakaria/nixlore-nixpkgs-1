From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hledger-fmt: init at 0.2.8
Date: Sat, 24 May 2025 07:11:04 +0000
Message-ID: <410425.patch.40fd893e23c0@nixpkgs.nixlore.dev>
In-Reply-To: <410425@nixpkgs.nixlore.dev>
References: <410425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410425/commits/40fd893e23c0571243608433cbd724b49ceea41c
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hledger-fmt/package.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/hl/hledger-fmt/package.nix

diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
new file mode 100644
index 000000000000..f457f270c052
--- /dev/null
+++ b/pkgs/by-name/hl/hledger-fmt/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hledger-fmt";
+  version = "0.2.8";
+
+  src = fetchCrate {
+    pname = "hledger-fmt";
+    inherit version;
+    hash = "sha256-to6GlMtxwCSBf85AoRJprMvkKEvOrgw+pmFXIFKQ3MA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-yv8qaFlUmixtiJGlKqmzTVv5WHV+GvTwPI0Naihioco=";
+
+  meta = {
+    homepage = "https://github.com/mondeja/hledger-fmt";
+    description = "Opinionated hledger's journal files formatter";
+    changelog = "https://github.com/mondeja/hledger-fmt/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "hledger-fmt";
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
