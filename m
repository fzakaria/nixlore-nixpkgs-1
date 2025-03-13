From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvm: init at 0.8.5
Date: Thu, 13 Mar 2025 02:43:26 +0000
Message-ID: <389418.patch.c14d5036e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <389418@nixpkgs.nixlore.dev>
References: <389418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389418/commits/c14d5036e0f7d91160367a7453ae29ff704ef713
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zv/zvm/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/zv/zvm/package.nix

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
new file mode 100644
index 000000000000..33ea16261403
--- /dev/null
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "zvm";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "tristanisham";
+    repo = "zvm";
+    tag = "v${version}";
+    hash = "sha256-1m/sNthkT2+qOMGLqXFtoY2F7aFeq5xzENFIEXhp+Z8=";
+  };
+
+  vendorHash = "sha256-QiE+aqiesygClFvdjIlyaRiC1I3qybCPuMxt/3HQUyA=";
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://www.zvm.app/";
+    downloadPage = "https://github.com/tristanisham/zvm";
+    changelog = "https://github.com/tristanisham/zvm/releases/tag/v${version}";
+    description = "Tool to manage and use different Zig versions";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "zvm";
+  };
+}
