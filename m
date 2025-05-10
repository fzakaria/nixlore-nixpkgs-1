From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitsnip: init at 0.1.1
Date: Sat, 10 May 2025 19:08:21 +0000
Message-ID: <405966.patch.e328459f0252@nixpkgs.nixlore.dev>
In-Reply-To: <405966@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966/commits/e328459f02520e992b0fbeba677a39e16d483b61
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitsnip/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitsnip/package.nix

diff --git a/pkgs/by-name/gi/gitsnip/package.nix b/pkgs/by-name/gi/gitsnip/package.nix
new file mode 100644
index 000000000000..6819055722b0
--- /dev/null
+++ b/pkgs/by-name/gi/gitsnip/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gitsnip";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "dagimg-dot";
+    repo = "gitsnip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-90lM9MPX45W513EQ5qH+s86nIWjTpQw6OIAzvTLU+4w=";
+  };
+
+  vendorHash = "sha256-m5mBubfbXXqXKsygF5j7cHEY+bXhAMcXUts5KBKoLzM=";
+
+  ldflags = [
+    "-s -w"
+    "-X github.com/dagimg-dot/gitsnip/internal/cli.version=${finalAttrs.version}"
+    "-X github.com/dagimg-dot/gitsnip/internal/cli.commit=refs/tags/v${finalAttrs.version}"
+    "-X github.com/dagimg-dot/gitsnip/internal/cli.builtBy=nixpkgs"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI tool to download specific folders from a git repository";
+    homepage = "https://github.com/dagimg-dot/gitsnip/";
+    changelog = "https://github.com/dagimg-dot/gitsnip/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+    mainProgram = "gitsnip";
+  };
+})
