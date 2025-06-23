From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overpush: init at 0.4.3
Date: Mon, 23 Jun 2025 09:53:04 +0000
Message-ID: <419205.patch.f1861478f944@nixpkgs.nixlore.dev>
In-Reply-To: <419205@nixpkgs.nixlore.dev>
References: <419205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419205/commits/f1861478f944944a9286479ae3b843784e19f66b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overpush/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ov/overpush/package.nix

diff --git a/pkgs/by-name/ov/overpush/package.nix b/pkgs/by-name/ov/overpush/package.nix
new file mode 100644
index 000000000000..08b603d3b0af
--- /dev/null
+++ b/pkgs/by-name/ov/overpush/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "overpush";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "mrusme";
+    repo = "overpush";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bs5Mlpod7bIQxekadU6xBhgC8nchli+BvxEH6NeMOKw=";
+  };
+
+  vendorHash = "sha256-wsuztFwEfluUxL2RjMP7Y+JtxQHr5oLwHkAL8UIHyVQ=";
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted, drop-in replacement for Pushover that can use XMPP";
+    homepage = "https://github.com/mrusme/overpush";
+    changelog = "https://github.com/mrusme/overpush/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "overpush";
+  };
+})
