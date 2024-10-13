From: "WGrav01" <63617338+WGrav01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-blame-someone-else: init at 0-unstable-6-13-2018
Date: Sun, 13 Oct 2024 02:36:49 +0000
Message-ID: <348184.patch.abfd04f97a1f@nixpkgs.nixlore.dev>
In-Reply-To: <348184@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184/commits/abfd04f97a1f37286d39a7c091d187a5c65936d1
X-GitHub-Login: WGrav01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-blame-someone-else/package.nix     | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-blame-someone-else/package.nix

diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
new file mode 100644
index 000000000000..a79f71a32c59
--- /dev/null
+++ b/pkgs/by-name/gi/git-blame-someone-else/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "git-blame-someone-else";
+  version = "0-unstable-6-13-2018";
+
+  src = fetchFromGitHub {
+    owner = "jayphelps";
+    repo = "git-blame-someone-else";
+    rev = "8d854c2d78cb98afdb9f5a73240e06393260b327";
+    hash = "sha256-xraG1dR5Q8oDlUXARgh0ql8eRwH4bJWblJFjH1wJcys=";
+  };
+
+  doCheck = true;
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Blame someone else for your bad code.";
+    longDescription = ''
+      A simple script to spoof a git commit as someone else. Created as a joke, not recommended for production use.
+    '';
+    homepage = "https://github.com/jayphelps/git-blame-someone-else";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wgrav ];
+    mainProgram = "git-blame-someone-else";
+    platforms = lib.platforms.all;
+  };
+}
