From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfmigrate: init at 0.4.1
Date: Mon, 14 Apr 2025 11:45:49 +0000
Message-ID: <398546.patch.a68460857be7@nixpkgs.nixlore.dev>
In-Reply-To: <398546@nixpkgs.nixlore.dev>
References: <398546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398546/commits/a68460857be7a0764e9a47bc860e7fbc93baf632
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfmigrate/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/tf/tfmigrate/package.nix

diff --git a/pkgs/by-name/tf/tfmigrate/package.nix b/pkgs/by-name/tf/tfmigrate/package.nix
new file mode 100644
index 000000000000..7af98f909ead
--- /dev/null
+++ b/pkgs/by-name/tf/tfmigrate/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tfmigrate";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "minamijoyo";
+    repo = "tfmigrate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hmNTtDYo6ldBbLKcvuorM5QHju1Na8W18+OAcawXSXg=";
+  };
+
+  vendorHash = "sha256-mm34U4nLow4lCz/AgfqYZJRb71GpQjR14+tm0hfmdDc=";
+
+  checkFlags = [
+    "-skip TestExecutorDir" # assumes /usr/bin to be present
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheck = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Terraform / OpenTofu state migration tool for GitOps ";
+    homepage = "https://github.com/minamijoyo/tfmigrate";
+    changelog = "https://github.com/minamijoyo/tfmigrate/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lykos153 ];
+    mainProgram = "tfmigrate";
+  };
+})
