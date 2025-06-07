From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hath-rust: init at 1.11.0
Date: Sat, 07 Jun 2025 05:35:23 +0000
Message-ID: <414652.patch.e926b19c2dd7@nixpkgs.nixlore.dev>
In-Reply-To: <414652@nixpkgs.nixlore.dev>
References: <414652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414652/commits/e926b19c2dd78f3e80bb7419da83d095d788ae7c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hath-rust/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ha/hath-rust/package.nix

diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
new file mode 100644
index 000000000000..ca25ac15359d
--- /dev/null
+++ b/pkgs/by-name/ha/hath-rust/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hath-rust";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "james58899";
+    repo = "hath-rust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y2DpYKUA6XdtkynHhavh2SLl9jR+WFCOoo+Ep3IEq7w=";
+  };
+
+  cargoHash = "sha256-al5JAiRzXFKuUdIRgnwkKEN9rHqU82/StiIjPkQjumU=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial Hentai@Home client written in Rust";
+    homepage = "https://github.com/james58899/hath-rust";
+    changelog = "https://github.com/james58899/hath-rust/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "hath-rust";
+  };
+})
