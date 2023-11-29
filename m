From: "tsandrini" <tomas.sandrini@seznam.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 20:24:08 +0000
Message-ID: <271023.patch.30fd50aaab13@nixpkgs.nixlore.dev>
In-Reply-To: <271023@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023/commits/30fd50aaab13d76a7c915996c447a14b59faa215
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pywalfox: refactor sha256->hash

pywalfox: convert hash to SRI format

pywalfox-native: init at 2.7.4

pywalfox-native: clean redundancy, del maintainer
---
 pkgs/by-name/py/pywalfox-native/package.nix | 22 +++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/py/pywalfox-native/package.nix

diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
new file mode 100644
index 000000000000..e52feb2d297d
--- /dev/null
+++ b/pkgs/by-name/py/pywalfox-native/package.nix
@@ -0,0 +1,22 @@
+{ lib, python3, fetchPypi }:
+
+python3.pkgs.buildPythonApplication rec {
+    pname = "pywalfox-native";
+    version = "2.7.4";
+
+    src = fetchPypi {
+      inherit version;
+      pname = "pywalfox";
+      hash = "sha256-Wec9fic4lXT7gBY04D2EcfCb/gYoZcrYA/aMRWaA7WY=";
+    };
+
+    pythonImportsCheck = [ "pywalfox" ];
+
+    meta = with lib; {
+      homepage = "https://github.com/Frewacom/pywalfox-native";
+      description = "Native app used alongside the Pywalfox addon";
+      mainProgram = "pywalfox";
+      license = licenses.mpl20;
+      maintainers = with maintainers; [ tsandrini ];
+    };
+  }
