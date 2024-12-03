From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repren: init at 1.0.1
Date: Tue, 03 Dec 2024 21:23:28 +0000
Message-ID: <361562.patch.ec1676e3cc19@nixpkgs.nixlore.dev>
In-Reply-To: <361562@nixpkgs.nixlore.dev>
References: <361562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361562/commits/ec1676e3cc190aedaf559409c06f783bcd639a2b
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repren: update meta
---
 pkgs/by-name/re/repren/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/re/repren/package.nix

diff --git a/pkgs/by-name/re/repren/package.nix b/pkgs/by-name/re/repren/package.nix
new file mode 100644
index 000000000000..08001520d047
--- /dev/null
+++ b/pkgs/by-name/re/repren/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "repren";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jlevy";
+    repo = "repren";
+    rev = "refs/tags/${version}";
+    hash = "sha256-X1+WIfa75KLhulAF5blnwbyXjFtZTwkM0nAqAvxwW5A=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  meta = {
+    description = "Simple but flexible command-line tool for rewriting file contents";
+    homepage = "https://github.com/jlevy/repren";
+    changelog = "https://github.com/jlevy/repren/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "repren";
+  };
+}
