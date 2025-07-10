From: "Benjamin Kitt" <benjamin.kitt@lob.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] claude-squad: init at 1.0.8
Date: Thu, 10 Jul 2025 21:21:03 +0000
Message-ID: <424155.patch.aa8c8bdd7ba1@nixpkgs.nixlore.dev>
In-Reply-To: <424155@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155/commits/aa8c8bdd7ba1c75a2d91b96870003614a9c179a7
X-GitHub-Login: benjaminkitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal application for managing multiple AI coding agents in isolated
workspaces using tmux and git worktrees. Supports agents like Claude Code,
Codex, Gemini, and Aider.

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/cl/claude-squad/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-squad/package.nix

diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
new file mode 100644
index 000000000000..fb4b57170cab
--- /dev/null
+++ b/pkgs/by-name/cl/claude-squad/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  tmux,
+  gh,
+}:
+
+buildGoModule rec {
+  pname = "claude-squad";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "smtg-ai";
+    repo = "claude-squad";
+    rev = "v${version}";
+    hash = "sha256-mzW9Z+QN4EQ3JLFD3uTDT2/c+ZGLzMqngl3o5TVBZN0=";
+  };
+
+  vendorHash = "sha256-BduH6Vu+p5iFe1N5svZRsb9QuFlhf7usBjMsOtRn2nQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  nativeBuildInputs = [
+    tmux
+    gh
+  ];
+
+  postInstall = ''
+    mv $out/bin/claude-squad $out/bin/cs
+  '';
+
+  meta = with lib; {
+    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
+    homepage = "https://github.com/smtg-ai/claude-squad";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ ];
+    mainProgram = "cs";
+    platforms = platforms.unix;
+  };
+}
\ No newline at end of file
