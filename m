From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrkflw: init at 3.0.0
Date: Tue, 22 Apr 2025 20:27:38 +0000
Message-ID: <400926.patch.324ba67c8d37@nixpkgs.nixlore.dev>
In-Reply-To: <400926@nixpkgs.nixlore.dev>
References: <400926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400926/commits/324ba67c8d379051750e9995ce0f5d121e2661d0
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrkflw/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/wr/wrkflw/package.nix

diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
new file mode 100644
index 000000000000..4ec0aec09d73
--- /dev/null
+++ b/pkgs/by-name/wr/wrkflw/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  docker,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wrkflw";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "wrkflw";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ErzlAVRyDyRo/AAbTjuBhuQtveRttB0ArUugIGuYMiY=";
+  };
+
+  cargoHash = "sha256-SbX0jWaihabl90L7KfRfFakvTDIpJcDjsfOr36T8+Xg=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    docker
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Validate and execute GitHub Actions workflows locally";
+    homepage = "https://github.com/bahdotsh/wrkflw";
+    changelog = "https://github.com/bahdotsh/wrkflw/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      awwpotato
+      FKouhai
+    ];
+    mainProgram = "wrkflw";
+  };
+})
