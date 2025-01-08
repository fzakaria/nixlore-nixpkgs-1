From: "nulladmin1" <shrey.deogade@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ingrid-core: init at 1.3.1
Date: Wed, 08 Jan 2025 03:25:21 +0000
Message-ID: <372015.patch.3cd722ec5539@nixpkgs.nixlore.dev>
In-Reply-To: <372015@nixpkgs.nixlore.dev>
References: <372015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372015/commits/3cd722ec5539ddeba2868d2b3dd003092045c895
X-GitHub-Login: nulladmin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ingrid-core/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/in/ingrid-core/package.nix

diff --git a/pkgs/by-name/in/ingrid-core/package.nix b/pkgs/by-name/in/ingrid-core/package.nix
new file mode 100644
index 000000000000..bb6db0f61ee8
--- /dev/null
+++ b/pkgs/by-name/in/ingrid-core/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "ingrid_core";
+  version = "1.3.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-/B7EEq101Bu4y+rFY9ISI7kGPXEfMdOzf+Oj9w/ND2U=";
+  };
+  cargoHash = "sha256-wO2b5Ckt6vtWjbYPfmrKSo9+KomGBL3PTk/UbMHn2sM=";
+
+  meta = with lib; {
+    description = "Crossword-generating library and CLI tool";
+    homepage = "https://ingrid.cx";
+  };
+}
