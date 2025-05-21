From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafanactl: init at 0.0.6
Date: Wed, 21 May 2025 11:28:50 +0000
Message-ID: <409380.patch.9829c006cc92@nixpkgs.nixlore.dev>
In-Reply-To: <409380@nixpkgs.nixlore.dev>
References: <409380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409380/commits/9829c006cc92d46ad5f18665770866df0f4c19e1
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Willi Carlsen <carlsenwilli@gmail.com>
---
 pkgs/by-name/gr/grafanactl/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gr/grafanactl/package.nix

diff --git a/pkgs/by-name/gr/grafanactl/package.nix b/pkgs/by-name/gr/grafanactl/package.nix
new file mode 100644
index 000000000000..b9ffc1d88c9a
--- /dev/null
+++ b/pkgs/by-name/gr/grafanactl/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "grafanactl";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "grafanactl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XpXfoD2Ln3YgMl02mEqoP8BIdT9gz45hMclii28D5xQ=";
+  };
+
+  vendorHash = "sha256-00FLRrQknuRPwmbkIazpCxRb34IY/OCxi/zgbuzBtWw=";
+
+  ldflags = [
+    "-X main.version=v${finalAttrs.version}"
+    "-X main.commit=unknown"
+    "-X main.date=unknown"
+  ];
+
+  subPackage = [ "cmd/grafanactl" ];
+
+  postInstall = ''
+    rm $out/bin/cmd-reference
+    rm $out/bin/config-reference
+    rm $out/bin/env-vars-reference
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool designed to simplify interaction with Grafana instances";
+    homepage = "https://github.com/grafana/grafanactl";
+    changelog = "https://github.com/grafana/grafanactl/tags/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wcarlsen ];
+    mainProgram = "grafanactl";
+  };
+})
