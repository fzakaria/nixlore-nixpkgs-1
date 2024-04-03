From: "Ben Lorenz" <bnlrnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] wlr-layout-ui: init at 1.4.3
Date: Wed, 03 Apr 2024 17:39:35 +0000
Message-ID: <301305.patch.18243e75ab02@nixpkgs.nixlore.dev>
In-Reply-To: <301305@nixpkgs.nixlore.dev>
References: <301305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301305/commits/18243e75ab029d7f29255e3637d0341d4cde0de1
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fdev31/wlr-layout-ui/releases/tag/1.4.3
---
 pkgs/by-name/wl/wlr-layout-ui/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/wl/wlr-layout-ui/package.nix

diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
new file mode 100644
index 000000000000..4ede82840b36
--- /dev/null
+++ b/pkgs/by-name/wl/wlr-layout-ui/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "wlr-layout-ui";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fdev31";
+    repo = "wlr-layout-ui";
+    rev = "${version}";
+    hash = "sha256-YGETpbgY/KIw680H/4J6TZMaHNP5mNhEuDyYvD5BeIE=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pyglet
+    tomli
+    tomli-w
+  ];
+
+  meta = with lib; {
+    description = "A simple GUI to setup the screens layout on wlroots based systems.";
+    homepage = "https://github.com/fdev31/wlr-layout-ui/";
+    changelog = "https://github.com/fdev31/wlr-layout-ui/releases/tag/${src.rev}";
+    maintainers = with maintainers; [ bnlrnz ];
+    mainProgram = "wlr-layout-ui";
+  };
+}
