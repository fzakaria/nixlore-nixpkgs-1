From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gojo: init at 0.3.2
Date: Fri, 31 Jan 2025 05:17:35 +0000
Message-ID: <378200.patch.05cb5303586d@nixpkgs.nixlore.dev>
In-Reply-To: <378200@nixpkgs.nixlore.dev>
References: <378200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378200/commits/05cb5303586d4a1640c50dcf7fc836ceea056dea
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojo/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/gojo/package.nix

diff --git a/pkgs/by-name/go/gojo/package.nix b/pkgs/by-name/go/gojo/package.nix
new file mode 100644
index 000000000000..0655db6a56bd
--- /dev/null
+++ b/pkgs/by-name/go/gojo/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "gojo";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "itchyny";
+    repo = "gojo";
+    tag = "v${version}";
+    hash = "sha256-DMFTB5CgJTWf+P9ntgBgzdmcF2qjS9t3iUQ1Rer+Ab4=";
+  };
+
+  vendorHash = "sha256-iVAPuc+83WZCs5WAAZIKEExDdwXQqswgso2XRVJB/bE=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "-v" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Yet another Go implementation of jo";
+    homepage = "https://github.com/itchyny/gojo";
+    changelog = "https://github.com/itchyny/gojo/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "gojo";
+  };
+}
