From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora: init at 0.14.0
Date: Mon, 24 Feb 2025 16:43:38 +0000
Message-ID: <384808.patch.7c98ca405ea6@nixpkgs.nixlore.dev>
In-Reply-To: <384808@nixpkgs.nixlore.dev>
References: <384808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384808/commits/7c98ca405ea65c091138df97a30c8104b8495c6e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ehmry to maintainers of sydbox because pandora inherits them.
---
 pkgs/by-name/pa/pandora/package.nix | 36 +++++++++++++++++++++++++++++
 pkgs/by-name/sy/sydbox/package.nix  |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandora/package.nix

diff --git a/pkgs/by-name/pa/pandora/package.nix b/pkgs/by-name/pa/pandora/package.nix
new file mode 100644
index 000000000000..e4b53cc6fb01
--- /dev/null
+++ b/pkgs/by-name/pa/pandora/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  sydbox,
+  pandora,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pandora";
+  version = "0.14.0";
+
+  src = sydbox.src.override {
+    tag = "pandora-${version}";
+    hash = "sha256-u5v3UwCK4UleHM7YcGZfCo6aYbfZQJLPRC6qcviKwuQ=";
+  };
+  sourceRoot = "${src.name}/pandora";
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-5xRpRWpeD2C3fFbSWWp+ZQ17FJIAs3cNQQ28dnRkhC0=";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = pandora;
+      command = "pandora -V";
+    };
+  };
+
+  meta = {
+    inherit (sydbox.meta) homepage license maintainers;
+    description = "Syd's log inspector & profile writer";
+    changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/raw/pandora-${version}/pandora/ChangeLog.md";
+    mainProgram = "pandora";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 0f247a1c50b8..bc528baab9b3 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -85,6 +85,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       mvs
       getchoo
+      ehmry
     ];
     mainProgram = "syd";
     platforms = lib.platforms.linux;
