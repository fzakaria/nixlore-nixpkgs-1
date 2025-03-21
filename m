From: "sd234678" <48051938+sd234678@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-bootstrap: init at 2.0.1.2
Date: Fri, 21 Mar 2025 10:24:39 +0000
Message-ID: <391803.patch.85c11e0b82eb@nixpkgs.nixlore.dev>
In-Reply-To: <391803@nixpkgs.nixlore.dev>
References: <391803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391803/commits/85c11e0b82eb368b58f792aa09785b881f974be6
X-GitHub-Login: sd234678
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-bootstrap/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-bootstrap/package.nix

diff --git a/pkgs/by-name/ni/nix-bootstrap/package.nix b/pkgs/by-name/ni/nix-bootstrap/package.nix
new file mode 100644
index 000000000000..b5f8c236384a
--- /dev/null
+++ b/pkgs/by-name/ni/nix-bootstrap/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  pkgs,
+  system ? builtins.currentSystem,
+}:
+let
+  src = fetchFromGitHub {
+    owner = "gchq";
+    repo = "nix-bootstrap";
+    tag = "2.0.1.2";
+    hash = "sha256-1GBXa1fVLQ15LF0XyQ/SJw3JMwcnzuaSM21RwgtzTSk=";
+  };
+  inherit (import "${src}/nix/haskell-env.nix" { nixpkgs = pkgs; }) baseHaskellPackages;
+in
+(import "${src}/nix/release.nix" {
+  inherit baseHaskellPackages;
+  nixpkgs = pkgs;
+}).nix-bootstrap.overrideAttrs
+  (
+    _: _: {
+      meta = {
+        description = "Generates nix-based devShells/builds for common project types";
+        homepage = "https://github.com/gchq/nix-bootstrap/blob/2.0.1.2/README.md";
+        license = lib.licenses.asl20;
+        maintainers = with lib.maintainers; [ sd234678 ];
+        mainProgram = "nix-bootstrap";
+        platforms = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
+      };
+    }
+  )
