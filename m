From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] adding new tool in nixpkg
Date: Sun, 23 Feb 2025 00:14:40 +0000
Message-ID: <384374.patch.a6fe44cfd7c2@nixpkgs.nixlore.dev>
In-Reply-To: <384374@nixpkgs.nixlore.dev>
References: <384374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384374/commits/a6fe44cfd7c2253c812daa1a996d0865fff7c2b4
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding find_dc tool build using go to help pentesters find dc in pentest
---
 pkgs/by-name/fi/find_dc/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/fi/find_dc/package.nix

diff --git a/pkgs/by-name/fi/find_dc/package.nix b/pkgs/by-name/fi/find_dc/package.nix
new file mode 100644
index 000000000000..51a34e1930db
--- /dev/null
+++ b/pkgs/by-name/fi/find_dc/package.nix
@@ -0,0 +1,24 @@
+{ pkgs, lib }:
+
+pkgs.buildGoModule rec {
+  pname = "find_dc";
+  version = "1.0.2";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "0xthefr34k";
+    repo = "find_dc";
+    rev = "v${version}";
+    hash = "sha256-rPw0H2jlCyeAKGLCR1Gvisv+hHCCmyRWi1k+i5zzxTg=";  # Replace with correct hash
+  };
+
+  vendorHash = null;  # No vendor dependencies
+
+  meta = {
+    description = "find_dc is a Go-based tool to process nxc output and find domain controllers.";
+    homepage = "https://github.com/0xthefr34k/find_dc";
+    license = pkgs.lib.licenses.mit;
+    maintainers = [ "0xthefr34k" ];
+    platforms = lib.platforms.all;
+  };
+}
+
