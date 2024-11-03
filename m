From: "Nipe Setiawan Harefa" <nipeharefa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidekick: init at 0.6.6
Date: Sun, 03 Nov 2024 21:30:22 +0000
Message-ID: <353505.patch.092fef0ac8b6@nixpkgs.nixlore.dev>
In-Reply-To: <353505@nixpkgs.nixlore.dev>
References: <353505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353505/commits/092fef0ac8b67f8edd3a613c413ffc0bfb6a6786
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidekick/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/si/sidekick/package.nix

diff --git a/pkgs/by-name/si/sidekick/package.nix b/pkgs/by-name/si/sidekick/package.nix
new file mode 100644
index 000000000000..3ff0b4340c44
--- /dev/null
+++ b/pkgs/by-name/si/sidekick/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  installShellFiles,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "sidekick";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "MightyMoud";
+    repo = "sidekick";
+    rev = "v${version}";
+    hash = "sha256-Y/dQRix/cxV3NGqTGtRP6Bcprj0jzzOpudgm9a1UMLc=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  doInstallCheck = true;
+
+  doCheck = true;
+
+  vendorHash = "sha256-35MThhVqCcIFH2oQNw6n73JqNVr2T6mXaIJMK9LiXq8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/mightymoud/sidekick/cmd.version=${version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sidekick \
+      --bash <($out/bin/sidekick completion bash) \
+      --fish <($out/bin/sidekick completion fish) \
+      --zsh <($out/bin/sidekick completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Command-line tool designed to simplify the process of deploying and managing applications on a VPS";
+    mainProgram = "sidekick";
+    homepage = "https://github.com/MightyMoud/sidekick";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nipeharefa ];
+  };
+}
