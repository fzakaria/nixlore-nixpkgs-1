From: "Philipp Joram" <nixpkgs@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cornelis: init at 0.2.0.0
Date: Mon, 15 Apr 2024 18:00:41 +0000
Message-ID: <304335.patch.465ae2d59925@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335/commits/465ae2d5992534eeac1d90cda289271ab81c97b8
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cornelis/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/co/cornelis/package.nix

diff --git a/pkgs/by-name/co/cornelis/package.nix b/pkgs/by-name/co/cornelis/package.nix
new file mode 100644
index 000000000000..0ad61b511347
--- /dev/null
+++ b/pkgs/by-name/co/cornelis/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  haskell,
+  haskellPackages,
+
+  # Test dependencies
+  cornelis,
+  runCommand,
+}:
+let
+  inherit (haskell.lib.compose) overrideCabal justStaticExecutables;
+  overrides = {
+    description = "agda-mode for Neovim";
+
+    passthru = {
+      tests = runCommand "cornelis-tests" { nativeBuildInputs = [ cornelis ]; } ''
+        cornelis --help > $out
+      '';
+    };
+  };
+in
+lib.pipe haskellPackages.cornelis [
+  (overrideCabal overrides)
+
+  # Reduce closure size
+  justStaticExecutables
+]
