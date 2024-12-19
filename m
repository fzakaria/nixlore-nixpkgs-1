From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfproviderdocs: init at 0.12.1
Date: Thu, 19 Dec 2024 15:29:10 +0000
Message-ID: <366576.patch.513a542b4633@nixpkgs.nixlore.dev>
In-Reply-To: <366576@nixpkgs.nixlore.dev>
References: <366576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366576/commits/513a542b4633a6feb2c4e6c41f7c379155fb5e0e
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfproviderdocs/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/tf/tfproviderdocs/package.nix

diff --git a/pkgs/by-name/tf/tfproviderdocs/package.nix b/pkgs/by-name/tf/tfproviderdocs/package.nix
new file mode 100644
index 000000000000..bf6a8db3482e
--- /dev/null
+++ b/pkgs/by-name/tf/tfproviderdocs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildGoModule rec {
+  pname = "tfproviderdocs";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "bflad";
+    repo = "tfproviderdocs";
+    tag = "v${version}";
+    hash = "sha256-KCkohIGkh6sg/e0qBi90hMqh/XQQNCBF6Di6V2gxqak=";
+  };
+
+  vendorHash = "sha256-fSb1C2W29zF6ygiIg6iq19A4B6ensZLqyPD5MhQ5ec8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/bflad/tfproviderdocs/version.Version=${version}"
+    "-X github.com/bflad/tfproviderdocs/version.VersionPrerelease="
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = with lib; {
+    description = "Terraform Provider Documentation Tool";
+    license = licenses.mpl20;
+    longDescription = ''
+      tfproviderdocs is an open-source tool for validating the documentation of Terraform providers.
+      It automates the checking of documentation based on the provider's code specifications and configurations.
+      This helps developers maintain consistent and up-to-date documentation.
+    '';
+    homepage = "https://github.com/bflad/tfproviderdocs";
+    maintainers = with maintainers; [ tembleking ];
+    mainProgram = "tfproviderdocs";
+  };
+}
