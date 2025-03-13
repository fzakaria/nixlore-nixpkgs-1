From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] go-mod-upgrade: init at 0.11.0
Date: Thu, 13 Mar 2025 03:19:49 +0000
Message-ID: <389421.patch.18cedcc5ac53@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/18cedcc5ac5353d305a81c6b434fb5152069b5b2
X-GitHub-Login: sandptel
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
