From: "Sebaguardian" <sebaguardian13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitget: init at 0.0.2
Date: Sat, 12 Apr 2025 15:27:30 +0000
Message-ID: <398168.patch.65405354df65@nixpkgs.nixlore.dev>
In-Reply-To: <398168@nixpkgs.nixlore.dev>
References: <398168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398168/commits/65405354df65ade56083fff249f456b025a04117
X-GitHub-Login: Sebaguardian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitget/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitget/package.nix

diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
new file mode 100644
index 000000000000..027c84ad49dc
--- /dev/null
+++ b/pkgs/by-name/ki/kitget/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kitget";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "adamperkowski";
+    repo = "kitget";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i26nu5SkcPhqwh+/bw1rz7h8K2u+hhSsOGiLj3sF1RQ=";
+  };
+
+  # the project does not implement rust unit testing
+  doCheck = false;
+  cargoHash = "sha256-RT2sl5p3d4FixtkpuUDLeMmFLN7kceoR3GCD5DW91mY=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/adamperkowski/kitget";
+    changelog = "https://github.com/adamperkowski/kitget/releases/tag/v${finalAttrs.version}";
+    description = "Display and customize cat images in your terminal";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sebaguardian ];
+    mainProgram = "kitget";
+  };
+})
