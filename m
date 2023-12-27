From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] termineter: init at 1.0.4
Date: Wed, 27 Dec 2023 14:58:45 +0000
Message-ID: <277125.patch.51b08120a27a@nixpkgs.nixlore.dev>
In-Reply-To: <277125@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125/commits/51b08120a27a0fbe3999097b7a3c61ba676deec4
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termineter/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/te/termineter/package.nix

diff --git a/pkgs/by-name/te/termineter/package.nix b/pkgs/by-name/te/termineter/package.nix
new file mode 100644
index 000000000000..6acb252f3aab
--- /dev/null
+++ b/pkgs/by-name/te/termineter/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "termineter";
+  version = "1.0.4";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rsmusllp";
+    repo = "termineter";
+    rev = "v${version}";
+    hash = "sha256-WZG5njKZxlhokRvghphH458e4b3i+ZWCn6zYtBGjvyM=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    crcelk
+    pluginbase
+    pyasn1
+    pyserial
+    smoke-zephyr
+    tabulate
+    termcolor
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Smart Meter Security Testing Framework";
+    homepage = "https://github.com/rsmusllp/termineter";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ t4ccer ];
+    mainProgram = "termineter";
+  };
+}
