From: =?utf-8?q?Micha=C5=82_Zaj=C4=85c?= <michal.zajac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] micro: init at 2.0.13
Date: Mon, 25 Dec 2023 17:30:51 +0000
Message-ID: <276746.patch.f7dada90d0de@nixpkgs.nixlore.dev>
In-Reply-To: <276746@nixpkgs.nixlore.dev>
References: <276746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276746/commits/f7dada90d0de91f3ff039e56c5127793d92bf4cc
X-GitHub-Login: Quintasan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/mi/micro/package.nix

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
new file mode 100644
index 000000000000..db9c70e09b0b
--- /dev/null
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -0,0 +1,21 @@
+{lib}:
+
+micro = buildGoModule rec {
+  pname = "micro";
+  version = "2.0.13";
+
+  src = fetchFromGitHub {
+    owner = "zyedidia";
+    repo = "micro";
+    rev = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "terminal-based text editor similar to nano";
+    homepage = "https://micro-editor.github.io";
+    license = licenses.mit;
+    maintainers = [ maintainers.quintasan ]
+    mainProgram = "micro";
+    platforms = platforms.all;
+  }
+}
