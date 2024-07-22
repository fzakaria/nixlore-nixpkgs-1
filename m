From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vwsfriend: init at 0.24.4
Date: Mon, 22 Jul 2024 10:51:17 +0000
Message-ID: <329128.patch.dacc5790c457@nixpkgs.nixlore.dev>
In-Reply-To: <329128@nixpkgs.nixlore.dev>
References: <329128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329128/commits/dacc5790c45790fac3ac1060131b285d6b3aa340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vw/vwsfriend/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/vw/vwsfriend/package.nix

diff --git a/pkgs/by-name/vw/vwsfriend/package.nix b/pkgs/by-name/vw/vwsfriend/package.nix
new file mode 100644
index 000000000000..42b65fd876a1
--- /dev/null
+++ b/pkgs/by-name/vw/vwsfriend/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "vwsfriend";
+  version = "0.24.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tillsteinbach";
+    repo = "VWsFriend";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tt71J+UAIgYY/ac3ZyNDVTrnRvaKU+5WXVe///Hyv2U=";
+  };
+
+  sourceRoot = "${src.name}/vwsfriend";
+
+  postPatch = ''
+    # we don't need pytest-runner, pylint, etc.
+    true > setup_requirements.txt
+
+    substituteInPlace requirements.txt \
+      --replace-fail psycopg2-binary psycopg2
+  '';
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  pythonRelaxDeps = true;
+
+  dependencies =
+    with python3.pkgs;
+    [
+      weconnect
+      hap-python
+      pypng
+      sqlalchemy
+      psycopg2
+      requests
+      werkzeug
+      flask
+      flask-login
+      flask-caching
+      wtforms
+      flask-wtf
+      flask-sqlalchemy
+      alembic
+      haversine
+    ]
+    ++ weconnect.optional-dependencies.Images
+    ++ hap-python.optional-dependencies.QRCode;
+
+  meta = {
+    changelog = "https://github.com/tillsteinbach/VWsFriend/blob/${src.rev}/CHANGELOG.md";
+    description = "VW WeConnect visualization and control";
+    homepage = "https://github.com/tillsteinbach/VWsFriend";
+    license = lib.licenses.mit;
+    mainProgram = "vwsfriend";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
