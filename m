From: "Ariel Richtman" <10679234+arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubectl-kcl: init at version 0.9.0
Date: Wed, 19 Mar 2025 13:08:17 +0000
Message-ID: <391282.patch.56844f9ee6d1@nixpkgs.nixlore.dev>
In-Reply-To: <391282@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282/commits/56844f9ee6d1316c363470885bec0cd7630590f6
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-kcl/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-kcl/package.nix

diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
new file mode 100644
index 000000000000..e40f848e88dd
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-kcl/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-kcl";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "kcl-lang";
+    repo = "kubectl-kcl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yuNQSO1xQCb5H55mOUTVrojeWWkDOmAGJIzUs6qCWO4=";
+  };
+
+  vendorHash = "sha256-GD4C4jlxVMpJ/bhpQ3VDkBMBBQkXyhMMga+WhVdvI/I=";
+
+  ldflags = [
+    "-X kcl-lang.io/kubectl-kcl/cmd.Version=${finalAttrs.version}"
+  ];
+
+  versionCheckProgramArg = [ "version" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Work with Kubernetes manifests using the KCL programming language";
+    mainProgram = "kubectl-kcl";
+    homepage = "https://github.com/kcl-lang/kubectl-kcl";
+    changelog = "https://github.com/kcl-lang/kubectl-kcl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.arichtman ];
+    platforms = lib.platforms.unix;
+  };
+})
