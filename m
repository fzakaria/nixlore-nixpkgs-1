From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smeagol: init at 0.5.0
Date: Sat, 19 Apr 2025 06:15:35 +0000
Message-ID: <399974.patch.000ac05957ff@nixpkgs.nixlore.dev>
In-Reply-To: <399974@nixpkgs.nixlore.dev>
References: <399974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399974/commits/000ac05957fffaed6673acd0f7d66c210830600f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/sm/smeagol/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sm/smeagol/package.nix

diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
new file mode 100644
index 000000000000..52aa642aee0a
--- /dev/null
+++ b/pkgs/by-name/sm/smeagol/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "smeagol";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "AustinWise";
+    repo = "smeagol";
+    tag = finalAttrs.version;
+    hash = "sha256-ILZ4TRL5yRGZuyyNPIpMgnlBGQAwbtTFlTaN3UYb5ls=";
+  };
+
+  cargoHash = "sha256-5OSrxm+NpuimE8Jwl5/VScKjuYNROX50KNiyBMZqCOw=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/smeagol-wiki";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Locally hosted wiki";
+    homepage = "https://smeagol.dev/";
+    changelog = "https://github.com/AustinWise/smeagol/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "smeagol-wiki";
+  };
+})
