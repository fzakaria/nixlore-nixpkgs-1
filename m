From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iggy-cli: init at 0.8.0
Date: Sat, 12 Oct 2024 23:21:23 +0000
Message-ID: <348168.patch.ff060b68840d@nixpkgs.nixlore.dev>
In-Reply-To: <348168@nixpkgs.nixlore.dev>
References: <348168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348168/commits/ff060b68840d071eb559fff054d810cc67fe84af
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/iggy-cli/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ig/iggy-cli/package.nix

diff --git a/pkgs/by-name/ig/iggy-cli/package.nix b/pkgs/by-name/ig/iggy-cli/package.nix
new file mode 100644
index 000000000000..6d8b62e3baff
--- /dev/null
+++ b/pkgs/by-name/ig/iggy-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+  pkg-config,
+  openssl,
+  darwin,
+  installShellFiles,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "iggy-cli";
+  version = "0.8.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-t0XFoy3AMAl7cpiTDxrUGgGm88UVsJaRcB9yDu3mPFo=";
+  };
+
+  cargoHash = "sha256-ltzC2lhedwlX/EuPg7OUeMWyntOriS5LutwRDbnHJAA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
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
+    changelog = "https://github.com/iggy-rs/iggy/commits/master/cli";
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
