From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limbo: init at 0.0.9
Date: Thu, 12 Dec 2024 21:10:26 +0000
Message-ID: <364720.patch.695aa047956f@nixpkgs.nixlore.dev>
In-Reply-To: <364720@nixpkgs.nixlore.dev>
References: <364720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364720/commits/695aa047956fb32dff69e5ac142f0fea75689e43
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limbo/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/limbo/package.nix

diff --git a/pkgs/by-name/li/limbo/package.nix b/pkgs/by-name/li/limbo/package.nix
new file mode 100644
index 000000000000..1d7f845f6195
--- /dev/null
+++ b/pkgs/by-name/li/limbo/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "limbo";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "tursodatabase";
+    repo = "limbo";
+    tag = "v${version}";
+    hash = "sha256-cUGakjq6PFUKSMPKGL1CcYUjDMzdTUWUqMs0J8ZNaeQ=";
+  };
+
+  cargoHash = "sha256-pXMfAMD8ThMQvYRLTYuPimPoN42OXOL8Li0LsoQ/13A=";
+
+  cargoBuildFlags = [
+    "-p"
+    "limbo"
+  ];
+  cargoTestFlags = cargoBuildFlags;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive SQL shell for Limbo";
+    homepage = "https://github.com/tursodatabase/limbo";
+    changelog = "https://github.com/tursodatabase/limbo/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "limbo";
+  };
+}
