From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-discord-presence: init at 0.8.0
Date: Fri, 23 May 2025 19:02:02 +0000
Message-ID: <410264.patch.537e9ee383a2@nixpkgs.nixlore.dev>
In-Reply-To: <410264@nixpkgs.nixlore.dev>
References: <410264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410264/commits/537e9ee383a2429d2d0fcb34ece1f9e299e8fca2
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zed-discord-presence/package.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ze/zed-discord-presence/package.nix

diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
new file mode 100644
index 000000000000..0e2b2007fcb8
--- /dev/null
+++ b/pkgs/by-name/ze/zed-discord-presence/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zed-discord-presence";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "xhyrom";
+    repo = "zed-discord-presence";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6KpjJajibMY7pBR5XhZf2KPBkBMkdcYKutifNdF3Hko=";
+  };
+
+  cargoBuildFlags = [ "--package discord-presence-lsp" ];
+  cargoHash = "sha256-2hQHhrbUYKDtFX8ZiDpVYrd9/g6bCi9XL0VwKDWFE+s=";
+
+  passthru.updateScript = nix-update-script { };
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
