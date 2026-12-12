From: "yueyinqiu" <me@yueyinqiu.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub: init at 2.3.1
Date: Sat, 12 Dec 2026 09:39:23 +0000
Message-ID: <601219.patch.df267b1a7e02@nixpkgs.nixlore.dev>
In-Reply-To: <601219@nixpkgs.nixlore.dev>
References: <601219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601219/commits/df267b1a7e02ab54704783ebac88738c35355714
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sub is a tool for organizing scripts into a unified command-line
interface. It allows the dynamic creation of a CLI from a directory
(and subdirectories) of scripts with support for documentation,
argument validation, and completions.

https://github.com/juanibiapina/sub

Assisted-by: pi 1.6.0 (Atria-Dawn)
---
 pkgs/by-name/su/sub/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/su/sub/package.nix

diff --git a/pkgs/by-name/su/sub/package.nix b/pkgs/by-name/su/sub/package.nix
new file mode 100644
index 000000000000..8a4b00ae5753
--- /dev/null
+++ b/pkgs/by-name/su/sub/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sub";
+  version = "2.3.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "juanibiapina";
+    repo = "sub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iE8b912YGlJ3ibezxScrc9T0up7jVjECPWtbr0edIuo=";
+  };
+
+  cargoHash = "sha256-xssWBuVJceVzP60cg2ONtJ8Q4QQI5RRu+DHf2LCkNAE=";
+
+  strictDeps = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for dynamically generating rich CLIs from scripts";
+    homepage = "https://github.com/juanibiapina/sub";
+    changelog = "https://github.com/juanibiapina/sub/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "sub";
+    maintainers = with lib.maintainers; [ yueyinqiu ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
