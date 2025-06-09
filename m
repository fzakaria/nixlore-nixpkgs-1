From: "Ashish Kumar" <143941235+ashish0kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tint: init at 0.1.6
Date: Mon, 09 Jun 2025 16:22:22 +0000
Message-ID: <415360.patch.52a4cdaeaeac@nixpkgs.nixlore.dev>
In-Reply-To: <415360@nixpkgs.nixlore.dev>
References: <415360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415360/commits/52a4cdaeaeacef95ef2278998e7db88da6662a32
X-GitHub-Login: ashish0kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tint/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ti/tint/package.nix

diff --git a/pkgs/by-name/ti/tint/package.nix b/pkgs/by-name/ti/tint/package.nix
new file mode 100644
index 000000000000..525070c414e4
--- /dev/null
+++ b/pkgs/by-name/ti/tint/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "tint";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "ashish0kumar";
+    repo = "tint";
+    tag = "v${version}";
+    hash = "sha256-TZYAcs6h4Fv0XpUqzgCcAF5cHGaVKMMCJ6MTAH6C6Jo=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Command-line tool to recolor images using theme palettes";
+    homepage = "https://github.com/ashish0kumar/tint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ashish0kumar ];
+    mainProgram = "tint";
+    platforms = lib.platforms.unix;
+  };
+}
