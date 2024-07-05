From: "AkechiShiro" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hextazy: init at 0.2
Date: Fri, 05 Jul 2024 11:52:50 +0000
Message-ID: <324795.patch.310919e07110@nixpkgs.nixlore.dev>
In-Reply-To: <324795@nixpkgs.nixlore.dev>
References: <324795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324795/commits/310919e0711035a1a2fe096637fcf14b5b25fb57
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add licence MIT
---
 pkgs/by-name/he/hextazy/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/he/hextazy/package.nix

diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
new file mode 100644
index 000000000000..d67f5cf25e66
--- /dev/null
+++ b/pkgs/by-name/he/hextazy/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hextazy";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "faelian";
+    repo = "hextazy";
+    rev = "${version}";
+    hash = "sha256-e1uoKMejdTz8KH7uFkZ9YCE1WTwaxCZjcxh4g2ermNY=";
+  };
+
+  cargoHash = "sha256-5Z+ptr1JmeiP4hK8k+M1d189I0X53/jRUEFwgWGK3xQ=";
+
+  meta = {
+    description = "TUI hexeditor in Rust with colored bytes";
+    homepage = "https://github.com/faelian/hextazy";
+    changelog = "https://github.com/faelian/hextazy/releases/tags/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ akechishiro ];
+    mainProgram = "hextazy";
+  };
+}
