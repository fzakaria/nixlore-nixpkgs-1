From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bed: init at 0.2.8
Date: Sat, 01 Mar 2025 15:01:00 +0000
Message-ID: <386116.patch.798804c030c2@nixpkgs.nixlore.dev>
In-Reply-To: <386116@nixpkgs.nixlore.dev>
References: <386116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386116/commits/798804c030c2c30090a5729df7e486cc3518a68d
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bed/package.nix | 41 +++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/be/bed/package.nix

diff --git a/pkgs/by-name/be/bed/package.nix b/pkgs/by-name/be/bed/package.nix
new file mode 100644
index 000000000000..a4baa4b38087
--- /dev/null
+++ b/pkgs/by-name/be/bed/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  which,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "bed";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "itchyny";
+    repo = "bed";
+    tag = "v${version}";
+    hash = "sha256-NXTQMyCI4PKaQPxZqklH03BEDMUrTCNtFUj2FNwIsNM=";
+  };
+  vendorHash = "sha256-tp83T6V4HM7SgpZASMWnIoqgw/s/DhdJMsCu2C6OuTo=";
+
+  nativeBuildInputs = [ which ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "-version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Binary editor written in Go";
+    homepage = "https://github.com/itchyny/bed";
+    changelog = "https://github.com/itchyny/bed/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "bed";
+  };
+}
