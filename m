From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mitmproxy-linux: init at 0.11.5
Date: Mon, 13 Jan 2025 12:04:11 +0000
Message-ID: <373425.patch.a73201e9724d@nixpkgs.nixlore.dev>
In-Reply-To: <373425@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425/commits/a73201e9724d0ce6170cc728a1cf9ad1f7bc6190
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mitmproxy-linux/default.nix               | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/mitmproxy-linux/default.nix

diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
new file mode 100644
index 000000000000..6e6478127324
--- /dev/null
+++ b/pkgs/development/python-modules/mitmproxy-linux/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  bpf-linker,
+  fetchFromGitHub,
+  rustPlatform,
+  mitmproxy,
+}:
+
+buildPythonPackage rec {
+  pname = "mitmproxy-linux";
+  version = "0.11.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mitmproxy";
+    repo = "mitmproxy_rs";
+    tag = "v${version}";
+    hash = "sha256-vC+Vsv7UWjkO+6lm7gAb91Ig04Y7r9gYQoz6R9xpxsA=";
+  };
+
+  postPatch = ''
+    substituteInPlace mitmproxy-linux/build.rs \
+      --replace-fail '"-Z",' "" \
+      --replace-fail '"build-std=core",' ""
+
+    substituteInPlace mitmproxy-linux-ebpf/.cargo/config.toml \
+      --replace-fail 'build-std = ["core"]' ""
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-CFsefq1zQLIYjZcfoy3afYfP/0MlBoi9kVx7FVGEKr0=";
+  };
+
+  RUSTFLAGS = "-C target-feature=";
+  RUSTC_BOOTSTRAP = 1;
+
+  buildAndTestSubdir = "mitmproxy-linux";
+
+  nativeBuildInputs = [
+    bpf-linker
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  # repo has no python tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mitmproxy_linux" ];
+
+  meta = {
+    description = "Rust bits in mitmproxy";
+    homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-linux";
+    changelog = "https://github.com/mitmproxy/mitmproxy_rs/blob/${src.rev}/CHANGELOG.md#${
+      lib.replaceStrings [ "." ] [ "" ] version
+    }";
+    license = lib.licenses.mit;
+    inherit (mitmproxy.meta) maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4258565766fd..1592f27c963a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8345,6 +8345,8 @@ self: super: with self; {
 
   mitmproxy = callPackage ../development/python-modules/mitmproxy { };
 
+  mitmproxy-linux = callPackage ../development/python-modules/mitmproxy-linux { };
+
   mitmproxy-macos = callPackage ../development/python-modules/mitmproxy-macos { };
 
   mitmproxy-rs = callPackage ../development/python-modules/mitmproxy-rs { };
