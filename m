From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mod-upgrade: init at 0.11.0
Date: Fri, 21 Feb 2025 11:08:46 +0000
Message-ID: <383895.patch.6dc8946ea719@nixpkgs.nixlore.dev>
In-Reply-To: <383895@nixpkgs.nixlore.dev>
References: <383895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383895/commits/6dc8946ea7197e5366012baf65eb1f1610996c70
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mod-upgrade/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/go-mod-upgrade/package.nix

diff --git a/pkgs/by-name/go/go-mod-upgrade/package.nix b/pkgs/by-name/go/go-mod-upgrade/package.nix
new file mode 100644
index 000000000000..8642544afa2c
--- /dev/null
+++ b/pkgs/by-name/go/go-mod-upgrade/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "go-mod-upgrade";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "oligot";
+    repo = "go-mod-upgrade";
+    tag = "v${version}";
+    hash = "sha256-RjP9Yt3jzLcgkPKFboMnOZw0qRJQzSRstQtadj8bzlI=";
+  };
+
+  vendorHash = "sha256-Qx+8DfeZyNSTf5k4juX7+0IXT4zY2LJMuMw3e1HrxBs=";
+
+  ldflags = [
+    "-X main.version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Update outdated Go dependencies interactively";
+    changelog = "https://github.com/oligot/go-mod-upgrade/releases/tag/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/oligot/go-mod-upgrade";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ polyfloyd ];
+  };
+}
