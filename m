From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-crx3: init at 1.5.1
Date: Sun, 23 Mar 2025 14:40:36 +0000
Message-ID: <392406.patch.3cfe289d3a81@nixpkgs.nixlore.dev>
In-Reply-To: <392406@nixpkgs.nixlore.dev>
References: <392406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392406/commits/3cfe289d3a813c3c33efb3798ece32fc8c1cd066
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-crx3/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/go/go-crx3/package.nix

diff --git a/pkgs/by-name/go/go-crx3/package.nix b/pkgs/by-name/go/go-crx3/package.nix
new file mode 100644
index 000000000000..f69c3d7a508c
--- /dev/null
+++ b/pkgs/by-name/go/go-crx3/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-crx3";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "mmadfox";
+    repo = "go-crx3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J3v3/Rz6rPTJnIEahWvJO6KGIC6idqJ/39wPC4zApbE=";
+  };
+
+  vendorHash = "sha256-LEIB/VZA3rqTeH9SesZ/jrfVddl6xtmoRWHP+RwGmCk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  checkFlags = [
+    # requires network access
+    "-skip=^TestDownloadFromWebStore$"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd crx3 \
+      --bash <($out/bin/crx3 completion bash) \
+      --fish <($out/bin/crx3 completion fish) \
+      --zsh <($out/bin/crx3 completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/crx3 --help >/dev/null
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Chrome browser extension tools";
+    homepage = "https://github.com/mmadfox/go-crx3";
+    changelog = "https://github.com/mmadfox/go-crx3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "crx3";
+  };
+})
