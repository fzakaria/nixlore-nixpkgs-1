From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] c3-lsp: init at 0.3.2
Date: Wed, 02 Oct 2024 14:48:09 +0000
Message-ID: <345945.patch.5cb00643629e@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/5cb00643629e960e2a7c6c2aa96d94feff1ba666
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3-lsp/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/c3/c3-lsp/package.nix

diff --git a/pkgs/by-name/c3/c3-lsp/package.nix b/pkgs/by-name/c3/c3-lsp/package.nix
new file mode 100644
index 000000000000..6f2e0b361c58
--- /dev/null
+++ b/pkgs/by-name/c3/c3-lsp/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "c3-lsp";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "pherrymason";
+    repo = "c3-lsp";
+    rev = "v${version}";
+    hash = "sha256-HD3NE2L1ge0pf8vtrKkYh4GIZg6lSPTZGFQ+LPbDup4=";
+  };
+
+  sourceRoot = "${src.name}/server";
+
+  vendorHash = "sha256-y+Qs3zuvTq/KRc1ziH0R7E10et+MaQW9xOsFmSdI7PM=";
+
+  postInstall = ''
+    mv $out/bin/lsp $out/bin/c3-lsp
+  '';
+
+  meta = {
+    description = "Language Server for C3 Language";
+    homepage = "https://github.com/pherrymason/c3-lsp";
+    changelog = "https://github.com/pherrymason/c3-lsp/blob/${src.rev}/changelog.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    mainProgram = "c3-lsp";
+    platforms = lib.platforms.all;
+  };
+}
