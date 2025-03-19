From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminal-toys: init at 0.5.0
Date: Wed, 19 Mar 2025 01:17:53 +0000
Message-ID: <391139.patch.0e13c2d6f8ba@nixpkgs.nixlore.dev>
In-Reply-To: <391139@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139/commits/0e13c2d6f8ba160ec3715ccf8433512166f15c47
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-toys/package.nix | 28 +++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/te/terminal-toys/package.nix

diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
new file mode 100644
index 000000000000..a005cfb18fe5
--- /dev/null
+++ b/pkgs/by-name/te/terminal-toys/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "terminal-toys";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Seebass22";
+    repo = "terminal-toys";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G4UfX1B4TM4w5KQreCXIZh91o0Tvezhz0ZxojyXRtX8=";
+  };
+
+  cargoHash = "sha256-hjWPWNwZxJkuoFuEUuf7SOSJ4CEtqwCOV5ZM7CGtvfY=";
+
+  meta = {
+    description = "Screensavers for your terminal";
+    homepage = "https://github.com/Seebass22/terminal-toys";
+    changelog = "https://github.com/Seebass22/terminal-toys/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "terminal-toys";
+  };
+})
