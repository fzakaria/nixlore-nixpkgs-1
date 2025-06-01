From: "Syl" <syl@sperg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tldx: init at 1.2.6
Date: Sun, 01 Jun 2025 18:47:28 +0000
Message-ID: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
In-Reply-To: <412998@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998/commits/df69de18617ab6a3340588238c70a490c03ffb8e
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldx/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/tl/tldx/package.nix

diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
new file mode 100644
index 000000000000..4e52c3492d4e
--- /dev/null
+++ b/pkgs/by-name/tl/tldx/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tldx";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "brandonyoungdev";
+    repo = "tldx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-inX/27nzju1ns6fKF3iFmgYOd8KpI/cLX+UM8LjeOVw=";
+  };
+
+  vendorHash = "sha256-gNU1YcvRXOvPsniZKE+XEQ7YaJTc5qjTRgCrnNMjfXw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/brandonyoungdev/tldx/cmd.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    license = lib.licenses.asl20;
+    mainProgram = "tldx";
+    description = "Domain availability research tool";
+    homepage = "https://github.com/brandonyoungdev/tldx";
+    changelog = "https://github.com/brandonyoungdev/tldx/blob/main/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ sylonin ];
+  };
+})
