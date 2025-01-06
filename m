From: "oli" <benmoreosm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inori: init at 0.2.1
Date: Mon, 06 Jan 2025 17:01:58 +0000
Message-ID: <371494.patch.0a7c2914aa20@nixpkgs.nixlore.dev>
In-Reply-To: <371494@nixpkgs.nixlore.dev>
References: <371494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371494/commits/0a7c2914aa205c31c9e36f5e3085e3a2844405bc
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inori: init at 0.2.1

apply suggestions
---
 pkgs/by-name/in/inori/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/in/inori/package.nix

diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
new file mode 100644
index 000000000000..74534d0ca1dc
--- /dev/null
+++ b/pkgs/by-name/in/inori/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "inori";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "eshrh";
+    repo = "inori";
+    tag = "v${version}";
+    hash = "sha256-D3umpem3Vj/T/UECe0qW7+qUpPgIJcRphIniURptgGE=";
+  };
+
+  cargoHash = "sha256-37rqKr+KtSuTI7pyah3nDWYnuusDyBdXjBHSrficPcE=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI Client for the Music Player Daemon (MPD)";
+    homepage = "https://github.com/eshrh/inori";
+    changelog = "https://github.com/eshrh/inori/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "inori";
+    maintainers = with lib.maintainers; [ olifloof ];
+  };
+}
