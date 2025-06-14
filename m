From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.betterproto-rust-codec: init at 0.1.1
Date: Sat, 14 Jun 2025 18:50:00 +0000
Message-ID: <416762.patch.e2e861227212@nixpkgs.nixlore.dev>
In-Reply-To: <416762@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762/commits/e2e861227212a1e40d2f022949474cd281a0b984
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../betterproto-rust-codec/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/betterproto-rust-codec/default.nix

diff --git a/pkgs/development/python-modules/betterproto-rust-codec/default.nix b/pkgs/development/python-modules/betterproto-rust-codec/default.nix
new file mode 100644
index 000000000000..b29c3d15b234
--- /dev/null
+++ b/pkgs/development/python-modules/betterproto-rust-codec/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build
+  cargo,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "betterproto-rust-codec";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "124C41p";
+    repo = "betterproto-rust-codec";
+    tag = "v${version}";
+    hash = "sha256-Q8oCk/VVe4Dcw6Z5PBFJBKRlsHgi6Jn+FWDqLH8BgYc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-zYXE55o1/Tt6XJahV6WcGANPM/9xk6uYwQLazkIJj7A=";
+  };
+
+  build-system = [
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  pythonImportsCheck = [
+    "betterproto_rust_codec"
+  ];
+
+  meta = {
+    description = "Converter between betterproto messages and the Protobuf wire format";
+    homepage = "https://github.com/124C41p/betterproto-rust-codec/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6732f404a038..eca2b8999fa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1806,6 +1806,8 @@ self: super: with self; {
 
   betterproto = callPackage ../development/python-modules/betterproto { };
 
+  betterproto-rust-codec = callPackage ../development/python-modules/betterproto-rust-codec { };
+
   bezier = callPackage ../development/python-modules/bezier { };
 
   beziers = callPackage ../development/python-modules/beziers { };
