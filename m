From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlpath-rs: init at 0.11.1
Date: Thu, 31 Oct 2024 15:20:46 +0000
Message-ID: <352638.patch.b4503f6c5d6a@nixpkgs.nixlore.dev>
In-Reply-To: <352638@nixpkgs.nixlore.dev>
References: <352638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352638/commits/b4503f6c5d6ac2e45e62739e8dcb3603b9d9c4a5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlpath-rs/package.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ya/yamlpath-rs/package.nix

diff --git a/pkgs/by-name/ya/yamlpath-rs/package.nix b/pkgs/by-name/ya/yamlpath-rs/package.nix
new file mode 100644
index 000000000000..e76a26e1a5ac
--- /dev/null
+++ b/pkgs/by-name/ya/yamlpath-rs/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yamlpath-rs";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "woodruffw";
+    repo = "yamlpath";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5aSXWt4UzQxM93CJxe7P23enh4Zywk8nh0cd5OehLYs=";
+  };
+
+  cargoHash = "sha256-w/7teo46xKmEpoeYqD2OAhLBqUIRaXynuCIbaIUCmbo=";
+
+  meta = {
+    description = "A library and CLI tool for format-preserving YAML queries";
+    changelog = "https://github.com/woodruffw/yamlpath/releases/tag/v${version}";
+    homepage = "https://github.com/woodruffw/yamlpath";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "yp";
+  };
+}
