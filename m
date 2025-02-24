From: "NexVeridian" <nexveridian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loco: 0.2.9 -> 0.14.0
Date: Mon, 24 Feb 2025 19:53:51 +0000
Message-ID: <384851.patch.00dd43044c03@nixpkgs.nixlore.dev>
In-Reply-To: <384851@nixpkgs.nixlore.dev>
References: <384851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384851/commits/00dd43044c03699f12cfc876dd43e7c288ca872a
X-GitHub-Login: NexVeridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loco-cli/package.nix | 29 ----------------------------
 pkgs/by-name/lo/loco/package.nix     | 29 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 30 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/lo/loco-cli/package.nix
 create mode 100644 pkgs/by-name/lo/loco/package.nix

diff --git a/pkgs/by-name/lo/loco-cli/package.nix b/pkgs/by-name/lo/loco-cli/package.nix
deleted file mode 100644
index c8e1e34ab927..000000000000
--- a/pkgs/by-name/lo/loco-cli/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "loco-cli";
-  version = "0.2.9";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-AhL+k5XEf8m1pyOECTlPwALUG/ELJeACfV2kulxlzaA=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-TwsnEkD6SVgyvtJHgG0Da+6K/bbDwnM8b4CMhba+ej8=";
-
-  #Skip trycmd integration tests
-  checkFlags = [ "--skip=cli_tests" ];
-
-  meta = {
-    description = "Loco CLI is a powerful command-line tool designed to streamline the process of generating Loco websites";
-    homepage = "https://loco.rs";
-    changelog = "https://github.com/loco-rs/loco/blob/master/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sebrut ];
-    mainProgram = "loco";
-  };
-}
diff --git a/pkgs/by-name/lo/loco/package.nix b/pkgs/by-name/lo/loco/package.nix
new file mode 100644
index 000000000000..26d3a3a6ff9e
--- /dev/null
+++ b/pkgs/by-name/lo/loco/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "loco";
+  version = "0.14.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-d13BuDPXZJ2cOgaNhX95Us+T4SoJZJAyCugSySHh7U8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-g7zfPO0/8a9PPdd8CPDWRUTWdQ29tFZ3uOSux8hcExo=";
+
+  #Skip trycmd integration tests
+  checkFlags = [ "--skip=cli_tests" ];
+
+  meta = {
+    description = "Loco CLI is a powerful command-line tool designed to streamline the process of generating Loco websites";
+    homepage = "https://loco.rs";
+    changelog = "https://github.com/loco-rs/loco/blob/master/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sebrut ];
+    mainProgram = "loco";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eb58e4fbd9d0..b1f412a25833 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -894,6 +894,7 @@ mapAliases {
 
   lobster-two = throw "'lobster-two' has been renamed to/replaced by 'google-fonts'"; # Converted to throw 2024-10-17
   loc = throw "'loc' has been removed due to lack of upstream maintenance. Consider 'tokei' as an alternative."; # Added 2025-01-25
+  loco-cli = loco; # Added 2025-02-24
   loop = throw "'loop' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   luna-icons = throw "luna-icons has been removed as it was removed upstream"; # Added 2024-10-29
   lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
