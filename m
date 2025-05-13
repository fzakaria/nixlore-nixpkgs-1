From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ty: init at 0.0.1-alpha.1
Date: Tue, 13 May 2025 22:29:58 +0000
Message-ID: <406881.patch.191a76089168@nixpkgs.nixlore.dev>
In-Reply-To: <406881@nixpkgs.nixlore.dev>
References: <406881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406881/commits/191a7608916849bb453ef084188dda3b0b8c13d0
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/ty/package.nix | 64 ++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ty/ty/package.nix

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
new file mode 100644
index 000000000000..390e047a5ec0
--- /dev/null
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  installShellFiles,
+
+  buildPackages,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ty";
+  version = "0.0.1-alpha.1";
+
+  src = fetchFromGitHub {
+    owner = "astral-sh";
+    repo = "ruff";
+    rev = "f8890b70c35b2d05a8fa21958077de2aab5ba2ad";
+    hash = "sha256-5kkUYa7fwGf+X11W//XXsEAna8fiNcl3bhALOiXjnHQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-zKy2hlU3Buy+SzN1lNEXb/7V6VlhbGOc78nz1/Ruk+0=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "ty"
+  ];
+
+  # Tests require python3
+  doCheck = false;
+
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd ty \
+        --bash <(${emulator} $out/bin/ty generate-shell-completion bash) \
+        --fish <(${emulator} $out/bin/ty generate-shell-completion fish) \
+        --zsh <(${emulator} $out/bin/ty generate-shell-completion zsh)
+    '';
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Extremely fast Python type checker and language server, written in Rust.";
+    homepage = "https://github.com/astral-sh/ty";
+    changelog = "https://github.com/astral-sh/ty/blob/${version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ryantm ];
+    mainProgram = "ty";
+  };
+}
