From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guesswidth: init at 0.4.0
Date: Sun, 02 Mar 2025 06:52:52 +0000
Message-ID: <386322.patch.457a59136e8a@nixpkgs.nixlore.dev>
In-Reply-To: <386322@nixpkgs.nixlore.dev>
References: <386322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386322/commits/457a59136e8a524bbd2cfe35fff73c7cfd807198
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guesswidth/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gu/guesswidth/package.nix

diff --git a/pkgs/by-name/gu/guesswidth/package.nix b/pkgs/by-name/gu/guesswidth/package.nix
new file mode 100644
index 000000000000..427880f139c4
--- /dev/null
+++ b/pkgs/by-name/gu/guesswidth/package.nix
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
+  pname = "guesswidth";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "noborus";
+    repo = "guesswidth";
+    tag = "v${version}";
+    hash = "sha256-afZYegG4q+KmvNP2yy/HGvP4V1mpOUCxRLWLTUHAK0M=";
+  };
+
+  vendorHash = "sha256-IGb+fM3ZOlGrLGFSUeUhZ9wDMKOBofDBYByAQlvXY14=";
+
+  ldflags = [
+    "-X github.com/noborus/guesswidth.version=v${version}"
+    "-X github.com/noborus/guesswidth.revision=${src.rev}"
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
+      installShellCompletion --cmd guesswidth \
+        --bash <(${emulator} $out/bin/guesswidth completion bash) \
+        --fish <(${emulator} $out/bin/guesswidth completion fish) \
+        --zsh <(${emulator} $out/bin/guesswidth completion zsh)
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
+    description = "Guess the width (fwf) output without delimiters in commands that output to the terminal";
+    homepage = "https://github.com/noborus/guesswidth";
+    changelog = "https://github.com/noborus/guesswidth/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "guesswidth";
+  };
+}
