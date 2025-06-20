From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] advance-touch: init at 1.0.2
Date: Fri, 20 Jun 2025 18:39:22 +0000
Message-ID: <418493.patch.f4da3ed0b1e9@nixpkgs.nixlore.dev>
In-Reply-To: <418493@nixpkgs.nixlore.dev>
References: <418493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418493/commits/f4da3ed0b1e9200ea87c5b93c4394020b19bb060
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/advance-touch/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ad/advance-touch/package.nix

diff --git a/pkgs/by-name/ad/advance-touch/package.nix b/pkgs/by-name/ad/advance-touch/package.nix
new file mode 100644
index 000000000000..3f494fc0d640
--- /dev/null
+++ b/pkgs/by-name/ad/advance-touch/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "advance-touch";
+  version = "1.0.2";
+  format = "setuptools";
+
+  disabled = python3.pkgs.pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "tanrax";
+    repo = "terminal-AdvancedNewFile";
+    rev = "a6306bcb0ab4d4024d336ae803f9713499e098e4";
+    sha256 = "sha256-c7vRUtlPuHQPMaVvK8u1esdLaExzl9RMZQs+CMLLkVY=";
+  };
+
+  dependencies = with python3.pkgs; [ click ];
+
+  meta = {
+    description = "Fast creation of files and directories, mimicking AdvancedNewFile (Vim plugin)";
+    homepage = "https://github.com/tanrax/terminal-AdvancedNewFile";
+    license = lib.licenses.mit;
+    mainProgram = "ad";
+    maintainers = with lib.maintainers; [ blemouzy ];
+  };
+}
