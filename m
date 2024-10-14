From: "efirestone" <efirestone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Python2 compatible version of chardet
Date: Mon, 14 Oct 2024 04:27:39 +0000
Message-ID: <348428.patch.1fa74fd0f19b@nixpkgs.nixlore.dev>
In-Reply-To: <348428@nixpkgs.nixlore.dev>
References: <348428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348428/commits/1fa74fd0f19bb2f487888447661f086fe300972f
X-GitHub-Login: efirestone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.3.0 of chardet was the last one that was compatible with Python 2.X (specifically 2.6+). This adds a package for that version within python2-modules.
---
 .../python2-modules/chardet/default.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/development/python2-modules/chardet/default.nix

diff --git a/pkgs/development/python2-modules/chardet/default.nix b/pkgs/development/python2-modules/chardet/default.nix
new file mode 100644
index 000000000000..3acc945a4e43
--- /dev/null
+++ b/pkgs/development/python2-modules/chardet/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "chardet";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5T44s6Sv5tETLeYrdACkrDY0Utxd/PjYjo4MzmY8aKo=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/chardet/chardet";
+    description = "Universal encoding detector";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [
+      domenkozar
+      efirestone
+    ];
+  };
+}
