From: "hbere" <git@berezowski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaymsg_workspace: init at 0.1.1
Date: Sun, 11 May 2025 16:12:28 +0000
Message-ID: <406209.patch.bc21031be351@nixpkgs.nixlore.dev>
In-Reply-To: <406209@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209/commits/bc21031be35122975b433f5cc535150976900d13
X-GitHub-Login: berezowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaymsg_workspace/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaymsg_workspace/package.nix

diff --git a/pkgs/by-name/sw/swaymsg_workspace/package.nix b/pkgs/by-name/sw/swaymsg_workspace/package.nix
new file mode 100644
index 000000000000..847e9988958c
--- /dev/null
+++ b/pkgs/by-name/sw/swaymsg_workspace/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaymsg_workspace";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "berezowski";
+    repo = "swaymsg_workspace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yP8YRcedK4O0tJBeWUqAlsGWwrWWY5QjIYHk+aD/rVc=";
+  };
+
+  cargoHash = "sha256-7UiRJ5nPHK2z00EmyIvmj39zYN1I2VVbpcE0R0j3oIY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage Sway Workspaces Utility";
+    homepage = "https://github.com/berezowski/swaymsg_workspace";
+    changelog = "https://github.com/berezowski/swaymsg_workspace/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "swaymsg_workspace";
+    maintainers = with lib.maintainers; [ berezowski ];
+    platforms = lib.platforms.linux;
+  };
+})
