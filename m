From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] met: init at 0.0.5
Date: Wed, 05 Mar 2025 12:40:08 +0000
Message-ID: <387282.patch.fba094ef77a9@nixpkgs.nixlore.dev>
In-Reply-To: <387282@nixpkgs.nixlore.dev>
References: <387282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387282/commits/fba094ef77a9e5f4301191a1d32fd3eb2f3446c6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/met/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/me/met/package.nix

diff --git a/pkgs/by-name/me/met/package.nix b/pkgs/by-name/me/met/package.nix
new file mode 100644
index 000000000000..9bb8ce3b9b9b
--- /dev/null
+++ b/pkgs/by-name/me/met/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "met";
+  version = "0.0.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jaxxstorm";
+    repo = "met";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nfI0sJSEsKTQZkM5grUBdC7PkzTapEgF1zYzIdkoN2I=";
+  };
+
+  vendorHash = "sha256-dl90ItX62FfDAzAHHBxp4ojegGCj2oMKl47BjsD2RU0=";
+
+  ldflags = [
+    "-X=main.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Dynamically render prometheus compatible metrics in your terminal";
+    homepage = "https://github.com/jaxxstorm/met";
+    changelog = "https://github.com/jaxxstorm/met/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    mainProgram = "met";
+  };
+})
