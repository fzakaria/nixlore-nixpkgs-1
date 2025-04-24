From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repro-env: init at 0.4.3
Date: Thu, 24 Apr 2025 19:49:41 +0000
Message-ID: <401544.patch.75f756da0fe8@nixpkgs.nixlore.dev>
In-Reply-To: <401544@nixpkgs.nixlore.dev>
References: <401544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401544/commits/75f756da0fe895dce9498960f218449ce5e33ec6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repro-env/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/re/repro-env/package.nix

diff --git a/pkgs/by-name/re/repro-env/package.nix b/pkgs/by-name/re/repro-env/package.nix
new file mode 100644
index 000000000000..56d319a77326
--- /dev/null
+++ b/pkgs/by-name/re/repro-env/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "repro-env";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "repro-env";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ViOUS7prwLl2C2BOlwqshFks+q+xeiAD4ONdKUcDgWU=";
+  };
+
+  cargoHash = "sha256-0ljIt84CqcdC01YXU6J7RlvkN/nlU6Thige8TricFus=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    changelog = "https://github.com/kpcyrd/repro-env/releases/tag/v${finalAttrs.version}";
+    description = "Dependency lockfiles for reproducible build environments";
+    homepage = "https://github.com/kpcyrd/repro-env";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "repro-env";
+  };
+})
