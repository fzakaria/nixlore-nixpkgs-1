From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stem: init at 1.8.2
Date: Thu, 04 Apr 2024 14:24:07 +0000
Message-ID: <301559.patch.421bea291367@nixpkgs.nixlore.dev>
In-Reply-To: <301559@nixpkgs.nixlore.dev>
References: <301559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301559/commits/421bea29136711c13c56cd8f7821fac625504164
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stem/default.nix | 27 +++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/stem/default.nix

diff --git a/pkgs/development/tools/stem/default.nix b/pkgs/development/tools/stem/default.nix
new file mode 100644
index 000000000000..ba7ce24611b1
--- /dev/null
+++ b/pkgs/development/tools/stem/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "stem";
+  version = "1.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "torproject";
+    repo = "stem";
+    rev = version;
+    hash = "sha256-9BXeE/sVa13jr8G060aWjc49zgDVBhjaR6nt4lSxc0g=";
+  };
+
+  nativeBuildInputs = with python3Packages; [ setuptools ];
+
+  meta = with lib; {
+    description = "Stem is a Python controller library for Tor";
+    homepage = "https://stem.torproject.org/";
+    license = with licenses.gpl3Only;
+    maintainers = with maintainers; [ tochiaha ];
+    mainProgram = "tor-prompt";
+  };
+}
