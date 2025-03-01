From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlsxsql: init at 0.4.0
Date: Sat, 01 Mar 2025 15:49:52 +0000
Message-ID: <386125.patch.cc026dfbf5c2@nixpkgs.nixlore.dev>
In-Reply-To: <386125@nixpkgs.nixlore.dev>
References: <386125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386125/commits/cc026dfbf5c2d4677ce5ef5807a928447cb486b3
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlsxsql/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/xl/xlsxsql/package.nix

diff --git a/pkgs/by-name/xl/xlsxsql/package.nix b/pkgs/by-name/xl/xlsxsql/package.nix
new file mode 100644
index 000000000000..21b98b2ade6e
--- /dev/null
+++ b/pkgs/by-name/xl/xlsxsql/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  buildPackages,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "xlsxsql";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "noborus";
+    repo = "xlsxsql";
+    tag = "v${version}";
+    hash = "sha256-OmNYrohWs4l7cReTBB6Ha9VuKPit1+P7a4QKhYwK5g8=";
+  };
+
+  vendorHash = "sha256-Zrt4NMoQePvipFyYpN+Ipgl2D6j/thCPhrQy4AbXOfQ=";
+
+  ldflags = [
+    "-X main.version=v${version}"
+    "-X main.revision=${src.rev}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd xlsxsql \
+        --bash <(${emulator} $out/bin/xlsxsql completion bash) \
+        --fish <(${emulator} $out/bin/xlsxsql completion fish) \
+        --zsh <(${emulator} $out/bin/xlsxsql completion zsh)
+    ''
+  );
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool that executes SQL queries on various files including xlsx files and outputs the results to various files";
+    homepage = "https://github.com/noborus/xlsxsql";
+    changelog = "https://github.com/noborus/xlsxsql/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "xlsxsql";
+  };
+}
