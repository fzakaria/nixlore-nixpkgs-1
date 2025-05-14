From: "aspauldingcode" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nightlight: init
Date: Wed, 14 May 2025 10:23:36 +0000
Message-ID: <406990.patch.476d41b41537@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/476d41b415379abaf9a83d5a5bb33640b637bf3c
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nightlight cargo hash added.

suggested changes

sri hash change, remove unnecessary wrapper
---
 pkgs/by-name/ni/nightlight/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ni/nightlight/package.nix

diff --git a/pkgs/by-name/ni/nightlight/package.nix b/pkgs/by-name/ni/nightlight/package.nix
new file mode 100644
index 000000000000..187d99965d2e
--- /dev/null
+++ b/pkgs/by-name/ni/nightlight/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nightlight";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "smudge";
+    repo = "nightlight";
+    tag = "v${version}";
+    hash = "sha256-NOphjrqsnO5693Zw3NkX3c74I3PdJ8W6sxYwOEJ1yCU=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-v5Oo1AxwvJs66l9CtVjO+WfwgsM16zSLT1SSnDi1kSo=";
+
+  checkFlags = [
+    "--skip=repl"
+    "--skip=printer::tests"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/smudge/nightlight";
+    description = "CLI tool for configuring Night Shift macOS";
+    maintainers = with lib.maintainers; [ aspauldingcode ];
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.mit;
+    mainProgram = "nightlight";
+  };
+}
