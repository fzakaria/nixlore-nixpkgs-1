From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: init at 2.2.1
Date: Sun, 15 Dec 2024 19:27:03 +0000
Message-ID: <365421.patch.a52223e50f10@nixpkgs.nixlore.dev>
In-Reply-To: <365421@nixpkgs.nixlore.dev>
References: <365421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365421/commits/a52223e50f105be1bafbba981a4d163f5ebb2732
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Azure Data Exporter for BloodHound

https://github.com/SpecterOps/AzureHound
---
 pkgs/by-name/az/azurehound/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/az/azurehound/package.nix

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
new file mode 100644
index 000000000000..f6b07107b6da
--- /dev/null
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "azurehound";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "SpecterOps";
+    repo = "AzureHound";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DqoEtL0uyLsP/2PJdOpAmXryEZQDlyGWPQHThF+3gJA=";
+  };
+
+  vendorHash = "sha256-FG3207OTzkMEoSvQsTH7Ky9T3ur7glG7k0ERfd12SO0=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/bloodhoundad/azurehound/v2/constants.Version=${version}"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Azure Data Exporter for BloodHound";
+    homepage = "https://github.com/SpecterOps/AzureHound";
+    changelog = "https://github.com/SpecterOps/AzureHound/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "azurehound";
+  };
+}
