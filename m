From: =?utf-8?q?Nikita_Rja=C5=A1ko?= <github@nktrjsk.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] customtkinter: init at 5.2.2
Date: Wed, 03 Apr 2024 16:58:58 +0000
Message-ID: <301295.patch.4a70edddd55a@nixpkgs.nixlore.dev>
In-Reply-To: <301295@nixpkgs.nixlore.dev>
References: <301295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301295/commits/4a70edddd55acd3695725c778d79237db56e0241
X-GitHub-Login: nktrjsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/customtkinter/default.nix  | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/customtkinter/default.nix

diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
new file mode 100644
index 000000000000..23814473f01f
--- /dev/null
+++ b/pkgs/development/python-modules/customtkinter/default.nix
@@ -0,0 +1,42 @@
+with import <nixpkgs> {};
+# { lib
+# , buildPythonPackage
+# , fetchFromGithub
+# , pythonOlder
+# , darkdetect
+# , typing-extensions
+# , packaging
+# }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "customtkinter";
+  version = "5.2.2";
+  format = "build";
+
+  disabled = python3.pkgs.pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "TomSchimansky";
+    repo = "CustomTkinter";
+    rev = "v" + version;
+    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
+  };
+
+  propagatedBuildInputs = with python311Packages; [
+    darkdetect
+    typing-extensions
+    packaging
+  ];
+
+  pythonImportsCheck = [
+    "customtkinter"
+  ];
+
+  meta = with lib; {
+    description = "A modern and customizable python UI-library based on Tkinter: https://customtkinter.tomschimansky.com";
+    homepage = "https://customtkinter.tomschimansky.com/";
+    changelog = "https://github.com/TomSchimansky/CustomTkinter/blob/master/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nktrjsk ];
+  };
+}
\ No newline at end of file
