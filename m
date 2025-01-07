From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcdiag: init at 0.5.5
Date: Tue, 07 Jan 2025 05:30:57 +0000
Message-ID: <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
In-Reply-To: <371689@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689/commits/fe075cbcc161522b02c99d150babc1d555462013
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hc/hcdiag/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcdiag/package.nix

diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
new file mode 100644
index 000000000000..ba8545996246
--- /dev/null
+++ b/pkgs/by-name/hc/hcdiag/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "hcdiag";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "hcdiag";
+    tag = "v${version}";
+    hash = "sha256-ZzSGBw7DRh/VSDtXoMgJpGWVmJUF2G2yZaae+fKklMc=";
+  };
+
+  vendorHash = "sha256-MJg6mqG1bn941LqIr0TQhcgWBCwUtfujdpqf4rgCrWM=";
+
+  nativeInstallCheckHooks = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Collects and bundles product and platform diagnostics supporting Consul, Nomad, TFE, and Vault";
+    homepage = "https://github.com/hashicorp/hcdiag";
+    changelog = "https://github.com/hashicorp/hcdiag/raw/v${version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "hcdiag";
+  };
+}
