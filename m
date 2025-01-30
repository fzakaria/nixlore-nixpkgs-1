From: "Julian Kuhn" <juliankuhn06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alertmanager-gotify-bridge: init at 2.3.2
Date: Thu, 30 Jan 2025 16:38:53 +0000
Message-ID: <378055.patch.6ff535311243@nixpkgs.nixlore.dev>
In-Reply-To: <378055@nixpkgs.nixlore.dev>
References: <378055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378055/commits/6ff53531124379af406a9ce9218fc87f57c25d2e
X-GitHub-Login: juli0604
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../al/alertmanager-gotify-bridge/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/al/alertmanager-gotify-bridge/package.nix

diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
new file mode 100644
index 000000000000..09e19960b121
--- /dev/null
+++ b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "alertmanager-gotify-bridge";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "DRuggeri";
+    repo = "alertmanager_gotify_bridge";
+    tag = "v${version}";
+    hash = "sha256-jG4SC+go6ZxdV1RtLJjZdL4I8jLayY5JKK8mlMDD2pE=";
+  };
+
+  vendorHash = "sha256-EjsfY8Ys0Fd99sx7OsZ2jcstdVloqDQQj5xfoIVSX9E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/alertmanager_gotify_bridge";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bridge between Prometheus AlertManager and a Gotify server";
+    homepage = "https://github.com/DRuggeri/alertmanager_gotify_bridge";
+    changelog = "https://github.com/DRuggeri/alertmanager_gotify_bridge/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ juli0604 ];
+    mainProgram = "alertmanager_gotify_bridge";
+  };
+}
