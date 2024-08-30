From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 04:04:03 +0000
Message-ID: <338317.patch.9cd5ad85f5b7@nixpkgs.nixlore.dev>
In-Reply-To: <338317@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317/commits/9cd5ad85f5b77cfedadca5780add99095b940e89
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ov/overturemaps/package.nix

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
new file mode 100644
index 000000000000..e0ef41b52945
--- /dev/null
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "overturemaps";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JsgufE8Xmw7xXVypM+g3Vjmf5fL/FQRxddGSpQ762PQ=";
+  };
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    click
+    pyarrow
+    shapely
+  ];
+
+  meta = {
+    description = "Official command-line tool of the Overture Maps Foundation";
+    homepage = "https://overturemaps.org/";
+    mainProgram = "overturemaps";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ crimeminister ];
+  };
+}
