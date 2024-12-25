From: "lewistorrington" <lu5a@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upcloud-cli: init at 3.14.0
Date: Wed, 25 Dec 2024 13:46:53 +0000
Message-ID: <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
In-Reply-To: <368124@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124/commits/438a86097ab7245b29f5b9a04027ca5ad873aa32
X-GitHub-Login: oystercafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upcloud-cli/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/up/upcloud-cli/package.nix

diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
new file mode 100644
index 000000000000..05f2c95084f8
--- /dev/null
+++ b/pkgs/by-name/up/upcloud-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "upcloud-cli";
+  version = "3.14.0";
+
+  src = fetchFromGitHub {
+    owner = "UpCloudLtd";
+    repo = "upcloud-cli";
+    tag = "v${version}";
+    hash = "sha256-zKPoJFfgqi6ZIeZKJy7YeYuqHWVPH0LXvWpOYCEM7dE=";
+  };
+
+  vendorHash = "sha256-76bLk4zten9SGXbt/M8VKPSylCwQqclyscSVQQaAtbA=";
+
+  ldflags = [
+    "-s -w -X github.com/UpCloudLtd/upcloud-cli/v3/internal/config.Version=${version}"
+  ];
+
+  subPackages = [
+    "cmd/upctl"
+    "internal/*"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/upctl";
+  versionCheckProgramArg = [ "version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = lib.nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/UpCloudLtd/upcloud-cli/blob/refs/tags/v${version}/CHANGELOG.md";
+    description = "Command-line tool for managing UpCloud services";
+    homepage = "https://github.com/UpCloudLtd/upcloud-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lu1a ];
+    mainProgram = "upctl";
+  };
+}
