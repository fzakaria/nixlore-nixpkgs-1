From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-discord-presence: init at 0.7.0
Date: Fri, 11 Apr 2025 21:13:05 +0000
Message-ID: <398012.patch.df84216c10bb@nixpkgs.nixlore.dev>
In-Reply-To: <398012@nixpkgs.nixlore.dev>
References: <398012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398012/commits/df84216c10bbad2ae9b34c2cd55835c75b7fac1a
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zed-discord-presence/package.nix       | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ze/zed-discord-presence/package.nix

diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
new file mode 100644
index 000000000000..0117eb18d99d
--- /dev/null
+++ b/pkgs/by-name/ze/zed-discord-presence/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zed-discord-presence";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "xhyrom";
+    repo = "zed-discord-presence";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eNwfpmuEhQtlcF1edk9hZKKhI5OMK1EbCp5tlJUY+28=";
+  };
+
+  cargoBuildFlags = [ "--package discord-presence-lsp" ];
+  cargoHash = "sha256-JLNCEeo9fKeV4vTtPs+Yj2wRO1RKP2fuetrPlXcPBjA=";
+
+  meta = {
+    description = "Discord rich presence for Zed";
+    homepage = "https://github.com/xhyrom/zed-discord-presence";
+    changelog = "https://github.com/xhyrom/zed-discord-presence/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+    mainProgram = "discord-presence-lsp";
+  };
+})
