From: =?utf-8?q?Benjamin_Gro=C3=9Fe?= <ste3ls@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdfried: init at 0.12.1
Date: Fri, 23 May 2025 14:14:18 +0000
Message-ID: <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
In-Reply-To: <410180@nixpkgs.nixlore.dev>
References: <410180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410180/commits/e0d3828e91f752b6084876861f621ba22f7c7a1c
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/md/mdfried/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/md/mdfried/package.nix

diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
new file mode 100644
index 000000000000..3b96cd56de0a
--- /dev/null
+++ b/pkgs/by-name/md/mdfried/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdfried";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "benjajaja";
+    repo = "mdfried";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pSJexHOfGB8KGTpPrqw+dgymDXyux0uH6CDsZcnsHlE=";
+  };
+
+  cargoHash = "sha256-ZcWoYfvYmesi7JPOeSmIj0L9qlsoOYf6SMO0XQy6KwA=";
+
+  doCheck = true;
+
+  meta = {
+    description = "Markdown viewer TUI for the terminal, with big text and image rendering";
+    homepage = "https://github.com/benjajaja/mdfried";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ benjajaja ];
+    platforms = lib.platforms.unix;
+    mainProgram = "mdfried";
+  };
+})
