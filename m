From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iggy-cli: init at 0.8.2
Date: Mon, 04 Nov 2024 19:14:29 +0000
Message-ID: <353688.patch.b7e2f547513f@nixpkgs.nixlore.dev>
In-Reply-To: <353688@nixpkgs.nixlore.dev>
References: <353688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353688/commits/b7e2f547513f652da5efdd961e5eb05997383395
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/iggy-cli/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ig/iggy-cli/package.nix

diff --git a/pkgs/by-name/ig/iggy-cli/package.nix b/pkgs/by-name/ig/iggy-cli/package.nix
new file mode 100644
index 000000000000..6765d7a47eb0
--- /dev/null
+++ b/pkgs/by-name/ig/iggy-cli/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  openssl,
+  installShellFiles,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "iggy-cli";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "iggy-rs";
+    repo = "iggy";
+    rev = "refs/tags/iggy-cli-${version}";
+    hash = "sha256-GRmufkrwRjX7hC57mSKijbAswM0C6aYWrNwuFAIdtGY=";
+  };
+
+  cargoHash = "sha256-XNwfgKUXayIN88Zg/2yj+oyPSqbxuLofhiCay7B0SQE=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "iggy"
+  ];
+
+  cargoTestFlags = cargoBuildFlags;
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [ openssl ];
+
+  OPENSSL_NO_VENDOR = 1;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd iggy \
+      --bash <($out/bin/iggy --generate bash) \
+      --zsh <($out/bin/iggy --generate zsh) \
+      --fish <($out/bin/iggy --generate fish)
+  '';
+
+  meta = {
+    description = "CLI for Iggy message streaming platform";
+    homepage = "https://github.com/iggy-rs/iggy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "iggy";
+  };
+}
