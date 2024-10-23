From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basilk: init at 0.2.0
Date: Wed, 23 Oct 2024 23:54:38 +0000
Message-ID: <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
In-Reply-To: <350812@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812/commits/aa1cc643da0c64b387f9277b3298c00628bc083d
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basilk/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ba/basilk/package.nix

diff --git a/pkgs/by-name/ba/basilk/package.nix b/pkgs/by-name/ba/basilk/package.nix
new file mode 100644
index 000000000000..449a089e3294
--- /dev/null
+++ b/pkgs/by-name/ba/basilk/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "basilk";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "gabalpha";
+    repo = "basilk";
+    tag = version;
+    hash = "sha256-b77vVf+WbDNzKwGaMJvgMEMCC41h5TXmg45OM9g4v+4=";
+  };
+
+  cargoHash = "sha256-ZYyRUqWbwAoNaGuCXJvqWTgUm5jNpihqvPe5SsfjEq4=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Terminal User Interface (TUI) to manage your tasks with minimal kanban logic";
+    homepage = "https://github.com/gabalpha/basilk";
+    changelog = "https://github.com/GabAlpha/basilk/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thtrf ];
+    mainProgram = "basilk";
+  };
+}
