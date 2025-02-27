From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdq: init at 0.3.1
Date: Thu, 27 Feb 2025 09:23:32 +0000
Message-ID: <385510.patch.635c44c48fa0@nixpkgs.nixlore.dev>
In-Reply-To: <385510@nixpkgs.nixlore.dev>
References: <385510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385510/commits/635c44c48fa0401a26adcafcee448b6ad382b30b
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdq/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/md/mdq/package.nix

diff --git a/pkgs/by-name/md/mdq/package.nix b/pkgs/by-name/md/mdq/package.nix
new file mode 100644
index 000000000000..fdd5bb8a309e
--- /dev/null
+++ b/pkgs/by-name/md/mdq/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdq";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "yshavit";
+    repo = "mdq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IMDyPIuG5Zyp323XYsFcFo0yNimCm2DV9rY+Ac0DiZo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-GxQ9YyofalnIP3EtGVpIpg7s8QW2d1Z/gFF2CUBg1P0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Like jq but for Markdown: find specific elements in a md doc";
+    homepage = "https://github.com/yshavit/mdq";
+    changelog = "https://github.com/yshavit/mdq/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    mainProgram = "mdq";
+  };
+})
