From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seventeenlands: init at 0.1.42
Date: Tue, 18 Jun 2024 06:35:03 +0000
Message-ID: <320700.patch.8cdb09fe99e0@nixpkgs.nixlore.dev>
In-Reply-To: <320700@nixpkgs.nixlore.dev>
References: <320700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320700/commits/8cdb09fe99e013f5f96f59368809d876a5087ac9
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seventeenlands/package.nix | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/se/seventeenlands/package.nix

diff --git a/pkgs/by-name/se/seventeenlands/package.nix b/pkgs/by-name/se/seventeenlands/package.nix
new file mode 100644
index 000000000000..821b23bf025c
--- /dev/null
+++ b/pkgs/by-name/se/seventeenlands/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchPypi,
+  lib,
+  python3,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "seventeenlands";
+  version = "0.1.42";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-P/imV4vvyd6wgjqXzgfIAURFtFhLwX1eS8eiPl79oZk=";
+  };
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "seventeenlands" ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python-dateutil
+    requests
+    tkinter
+  ];
+
+  meta = with lib; {
+    description = "Client for passing relevant events from MTG Arena logs to the 17Lands REST endpoint, also known as mtga-log-client";
+    homepage = "https://www.17lands.com/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ sephi ];
+    mainProgram = "seventeenlands";
+  };
+}
