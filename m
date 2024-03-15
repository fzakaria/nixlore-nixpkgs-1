From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] red-commons: init at 1.0.0
Date: Fri, 15 Mar 2024 15:31:44 +0000
Message-ID: <296176.patch.b1c33ee44a93@nixpkgs.nixlore.dev>
In-Reply-To: <296176@nixpkgs.nixlore.dev>
References: <296176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296176/commits/b1c33ee44a939de1a7acf5176dca05da3be81a46
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/red-commons/default.nix    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/red-commons/default.nix

diff --git a/pkgs/development/python-modules/red-commons/default.nix b/pkgs/development/python-modules/red-commons/default.nix
new file mode 100644
index 000000000000..80015a37a371
--- /dev/null
+++ b/pkgs/development/python-modules/red-commons/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, flit-core
+, black
+, flake8
+, isort
+}:
+
+buildPythonPackage rec {
+  pname = "red-commons";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "Red-Commons";
+    inherit version;
+    hash = "sha256-ubzFXHKAHDPrDHeq9IBB0Bi/tfEpMFPP+KPhDk0z5S0=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      black
+      flake8
+      isort
+    ];
+  };
+
+  pythonImportsCheck = [ "red_commons" ];
+
+  meta = with lib; {
+    description = "Common utilities used by multiple projects maintained by Cog Creators";
+    homepage = "https://pypi.org/project/Red-Commons/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ laggron42 ];
+  };
+}
