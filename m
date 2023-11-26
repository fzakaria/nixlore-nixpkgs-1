From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtv-dl: init at 0.24.0
Date: Sun, 26 Nov 2023 18:28:55 +0000
Message-ID: <270215.patch.629ca9981fa4@nixpkgs.nixlore.dev>
In-Reply-To: <270215@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215/commits/629ca9981fa42c438612b5a08666bd9fb49b2d93
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtv-dl/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtv-dl/package.nix

diff --git a/pkgs/by-name/mt/mtv-dl/package.nix b/pkgs/by-name/mt/mtv-dl/package.nix
new file mode 100644
index 000000000000..dc9b77de6982
--- /dev/null
+++ b/pkgs/by-name/mt/mtv-dl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "mtv-dl";
+  version = "0.24.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mtv_dl";
+    inherit version;
+    hash = "sha256-8dr0qTp5yMbuufUht5RoDSg8hEcQTAdNb9neFx6rGJY=";
+  };
+
+  build-system = with python3.pkgs; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    certifi
+    docopt
+    durationpy
+    ijson
+    iso8601
+    pyyaml
+    rich
+  ];
+
+  pythonImportsCheck = [ "mtv_dl" ];
+
+  meta = with lib; {
+    description = "Command line tool to download videos from sources available through MediathekView";
+    homepage = "https://github.com/fnep/mtv_dl";
+    license = licenses.mit;
+    mainProgram = "mtv_dl";
+    maintainers = with maintainers; [ jtrees ];
+  };
+}
