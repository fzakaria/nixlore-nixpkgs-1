From: "Nydragon" <6582485n@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-obsidian: init at 0.1.0
Date: Thu, 16 May 2024 16:42:16 +0000
Message-ID: <312259.patch.b8586717f505@nixpkgs.nixlore.dev>
In-Reply-To: <312259@nixpkgs.nixlore.dev>
References: <312259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312259/commits/b8586717f5051add66a978f27a2073e3ad86d5ac
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rofi-obsidian is a rofi plugin that allows opening vaults from rofi
---
 pkgs/by-name/ro/rofi-obsidian/package.nix | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofi-obsidian/package.nix

diff --git a/pkgs/by-name/ro/rofi-obsidian/package.nix b/pkgs/by-name/ro/rofi-obsidian/package.nix
new file mode 100644
index 000000000000..5ab8d19be5f6
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-obsidian/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage {
+  pname = "rofi-obsidian";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Nydragon";
+    repo = "rofi-obsidian";
+    rev = "c8f34e424a59b8a15bc77152462d59cfff7fc20e";
+    hash = "sha256-t/neFiLdrA37jknLEsHmWhCug5BS40HgQpQ5a1svtQw=";
+  };
+
+  cargoHash = "sha256-Eikzn7ZMsrujBdzmsiHGSYAJ+kGBgQAaiVJzixHknWM=";
+
+  meta = {
+    description = "Launch your Obsidian vaults from the comfort of rofi";
+    homepage = "https://github.com/Nydragon/rofi-obsidian";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ nydragon ];
+    mainProgram = "rofi-obsidian";
+  };
+}
