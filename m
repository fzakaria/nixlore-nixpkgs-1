From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgsl-analyzer: init at 0.8.1
Date: Tue, 03 Dec 2024 22:42:22 +0000
Message-ID: <361578.patch.740d2fb5ada2@nixpkgs.nixlore.dev>
In-Reply-To: <361578@nixpkgs.nixlore.dev>
References: <361578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361578/commits/740d2fb5ada22320273c20d78b51c64c6bcae44c
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wgsl-analyzer: update meta
---
 pkgs/by-name/wg/wgsl-analyzer/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wg/wgsl-analyzer/package.nix

diff --git a/pkgs/by-name/wg/wgsl-analyzer/package.nix b/pkgs/by-name/wg/wgsl-analyzer/package.nix
new file mode 100644
index 000000000000..f432e31bdd9f
--- /dev/null
+++ b/pkgs/by-name/wg/wgsl-analyzer/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wgsl-analyzer";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "wgsl-analyzer";
+    repo = "wgsl-analyzer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bhosTihbW89vkqp1ua0C1HGLJJdCNfRde98z4+IjkOc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-+SeVxobUh2o2xNVBgXf1AgGI6hpNkoDNzXcKfabKEVc=";
+
+  checkFlags = [
+    # Imports failures
+    "--skip=tests::parse_import"
+    "--skip=tests::parse_import_colon"
+    "--skip=tests::parse_string_import"
+    "--skip=tests::struct_recover_3"
+  ];
+
+  meta = {
+    description = "Language server implementation for the WGSL shading language";
+    homepage = "https://github.com/wgsl-analyzer/wgsl-analyzer";
+    changelog = "https://github.com/wgsl-analyzer/wgsl-analyzer/releases/tag/v${version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "wgsl-analyzer";
+  };
+}
