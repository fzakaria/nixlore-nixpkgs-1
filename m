From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-edit: init at 0.1.0
Date: Wed, 04 Sep 2024 15:49:05 +0000
Message-ID: <339571.patch.c14563a5be12@nixpkgs.nixlore.dev>
In-Reply-To: <339571@nixpkgs.nixlore.dev>
References: <339571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339571/commits/c14563a5be1237619098e2dd830958ff9702ab19
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flake-edit/package.nix | 57 ++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fl/flake-edit/package.nix

diff --git a/pkgs/by-name/fl/flake-edit/package.nix b/pkgs/by-name/fl/flake-edit/package.nix
new file mode 100644
index 000000000000..e3d0522026d0
--- /dev/null
+++ b/pkgs/by-name/fl/flake-edit/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  installShellFiles,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flake-edit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "a-kenji";
+    repo = "flake-edit";
+    rev = "v${version}";
+    hash = "sha256-dNTvAYBVZLeDlC1bsaonwojE7+1CD16/sCxtQVvT9WE=";
+  };
+
+  cargoHash = "sha256-ipLjbfnNqrUUD40awRnE8URX5pHhG4SwUM9JedoBM8Y=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  env.ASSET_DIR = "target/assets";
+
+  postInstall = ''
+    installManPage target/assets/flake-edit.1
+
+    installShellCompletion --bash --name flake-edit.bash target/assets/flake-edit.bash
+    installShellCompletion --fish --name flake-edit.fish target/assets/flake-edit.fish
+    installShellCompletion --zsh --name _flake-edit target/assets/_flake-edit
+  '';
+
+  meta = {
+    description = "Edit your flake inputs with ease";
+    homepage = "https://github.com/a-kenji/flake-edit";
+    changelog = "https://github.com/a-kenji/flake-edit/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ a-kenji ];
+    mainProgram = "flake-edit";
+  };
+}
