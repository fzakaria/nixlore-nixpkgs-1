From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svd2rust-form: init at 0.13.0
Date: Thu, 26 Jun 2025 09:14:50 +0000
Message-ID: <420171.patch.8ace7bce144c@nixpkgs.nixlore.dev>
In-Reply-To: <420171@nixpkgs.nixlore.dev>
References: <420171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420171/commits/8ace7bce144c3da4c4136a9b4c583c2b7d29eb2f
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svd2rust-form/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sv/svd2rust-form/package.nix

diff --git a/pkgs/by-name/sv/svd2rust-form/package.nix b/pkgs/by-name/sv/svd2rust-form/package.nix
new file mode 100644
index 000000000000..78e582437aa9
--- /dev/null
+++ b/pkgs/by-name/sv/svd2rust-form/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "svd2rust-form";
+  version = "0.13.0";
+
+  src = fetchCrate {
+    pname = "form";
+    inherit (finalAttrs) version;
+    hash = "sha256-7+5HEyP7480UM5dydavoiclX3YTvW46V8r+Vpqt4xWk=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ItNBQKye1GD01KFBubMLxksv8OCWIxya/LlZ9g6Jdg8=";
+
+  meta = {
+    description = "Library for splitting apart a large file with multiple modules into the idiomatic rust directory structure";
+    mainProgram = "form";
+    homepage = "https://github.com/djmcgill/form";
+    changelog = "https://github.com/djmcgill/form/blob/main/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fidgetingbits ];
+  };
+})
