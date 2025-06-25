From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] opentalk-smtp-mailer: init at 0.13.1
Date: Wed, 25 Jun 2025 15:24:38 +0000
Message-ID: <419925.patch.e334ddefb1f2@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925/commits/e334ddefb1f25f199b5bffa35b8e3e8272590b02
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opentalk-smtp-mailer/package.nix       | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/opentalk-smtp-mailer/package.nix

diff --git a/pkgs/by-name/op/opentalk-smtp-mailer/package.nix b/pkgs/by-name/op/opentalk-smtp-mailer/package.nix
new file mode 100644
index 000000000000..a4c1e17cc340
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-smtp-mailer/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  versionCheckHook,
+  opentalk-controller,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opentalk-smtp-mailer";
+  version = "0.13.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.opencode.de";
+    owner = "opentalk";
+    repo = "smtp-mailer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RQSEn+KytOrMJKAhaKERXjXLCm+R9v65JTC/r0jOjT8=";
+  };
+
+  cargoHash = "sha256-E+HOA0Md8/iNNWkPSybJcPuUW9i0cQH9su90g8fd+jQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    inherit (opentalk-controller.passthru) updateScript;
+  };
+
+  meta = {
+    description = "SMTP mailer service for OpenTalk to send out invites and updates on meetings";
+    homepage = "https://gitlab.opencode.de/opentalk/smtp-mailer";
+    changelog = "https://gitlab.opencode.de/opentalk/smtp-mailer/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    mainProgram = "opentalk-smtp-mailer";
+  };
+})
