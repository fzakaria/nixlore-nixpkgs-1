From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootdev-cli: init at 1.19.0
Date: Thu, 24 Apr 2025 07:15:44 +0000
Message-ID: <401340.patch.26a949d2699e@nixpkgs.nixlore.dev>
In-Reply-To: <401340@nixpkgs.nixlore.dev>
References: <401340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401340/commits/26a949d2699ee70bbd60528527469ffe34ff207e
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootdev-cli/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootdev-cli/package.nix

diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
new file mode 100644
index 000000000000..a798a8854916
--- /dev/null
+++ b/pkgs/by-name/bo/bootdev-cli/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule rec {
+  pname = "bootdev-cli";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "bootdotdev";
+    repo = "bootdev";
+    tag = "v${version}";
+    hash = "sha256-5S4XjqajX1Y9XKxfWFDeFVC2d14/C9fo6zytbwXuW7E=";
+  };
+
+  vendorHash = "sha256-jhRoPXgfntDauInD+F7koCaJlX4XDj+jQSe/uEEYIMM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd bootdev \
+      --bash <($out/bin/bootdev completion bash) \
+      --zsh <($out/bin/bootdev completion zsh) \
+      --fish <($out/bin/bootdev completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/bootdev";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI used to complete coding challenges and lessons on Boot.dev";
+    homepage = "https://github.com/bootdotdev/bootdev";
+    changelog = "https://github.com/bootdotdev/bootdev/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vinnymeller ];
+    mainProgram = "bootdev";
+  };
+}
