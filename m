From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vi-mongo: init at 0.1.22
Date: Sun, 16 Feb 2025 09:58:53 +0000
Message-ID: <382525.patch.91bbf2540a4e@nixpkgs.nixlore.dev>
In-Reply-To: <382525@nixpkgs.nixlore.dev>
References: <382525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382525/commits/91bbf2540a4e16f2e1fe14daf483766be91fae3e
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vi-mongo: add updateScript

vi-mongo: add versionCheck
---
 pkgs/by-name/vi/vi-mongo/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/vi/vi-mongo/package.nix

diff --git a/pkgs/by-name/vi/vi-mongo/package.nix b/pkgs/by-name/vi/vi-mongo/package.nix
new file mode 100644
index 000000000000..66c152015a0e
--- /dev/null
+++ b/pkgs/by-name/vi/vi-mongo/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "vi-mongo";
+  version = "0.1.22";
+
+  src = fetchFromGitHub {
+    owner = "kopecmaciej";
+    repo = "vi-mongo";
+    tag = "v${version}";
+    hash = "sha256-OKeflsr823Z9KBgymJG2Z9C4OFxdbW8LzVCWLahMJ0s=";
+  };
+
+  vendorHash = "sha256-rKXrmK0ns3FB6EGyCJ2nYrCUsQ7yPm8dmzJioiVzHIc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/kopecmaciej/vi-mongo/cmd.version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MongoDB TUI manager designed to simplify data visualization and quick manipulation";
+    homepage = "https://github.com/kopecmaciej/vi-mongo";
+    changelog = "https://github.com/kopecmaciej/vi-mongo/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "vi-mongo";
+  };
+}
