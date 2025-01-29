From: "Dmitry Voronin" <hi@voronind.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctags-lsp: init at 0.6.1
Date: Wed, 29 Jan 2025 06:41:27 +0000
Message-ID: <377695.patch.e958b1f7cd40@nixpkgs.nixlore.dev>
In-Reply-To: <377695@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695/commits/e958b1f7cd40b6ef2020ea6176844e801ca33e01
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctags-lsp/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctags-lsp/package.nix

diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
new file mode 100644
index 000000000000..48b1773f239f
--- /dev/null
+++ b/pkgs/by-name/ct/ctags-lsp/package.nix
@@ -0,0 +1,57 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  jujutsu,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  universal-ctags,
+  versionCheckHook,
+}:
+buildGoModule rec {
+  pname = "ctags-lsp";
+  version = "0.6.1";
+  vendorHash = null;
+
+  src = fetchFromGitHub {
+    owner = "netmute";
+    repo = "ctags-lsp";
+    tag = "v${version}";
+    hash = "sha256-wSccfhVp1PDn/gj46r8BNskEuBuRIx1wydYAW1PV4cg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ctags-lsp \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          universal-ctags
+          git
+          jujutsu
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/netmute/ctags-lsp/releases/tag/v${version}";
+    description = "LSP implementation using universal-ctags as backend";
+    homepage = "https://github.com/netmute/ctags-lsp";
+    license = lib.licenses.mit;
+    mainProgram = "ctags-lsp";
+    maintainers = with lib.maintainers; [ voronind ];
+  };
+}
