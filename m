From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] taguette: init at 1.4.1
Date: Tue, 13 May 2025 12:41:36 +0000
Message-ID: <406742.patch.f44e670f66e9@nixpkgs.nixlore.dev>
In-Reply-To: <406742@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742/commits/f44e670f66e953422c8a9515b13330ed6dcc6a04
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taguette/package.nix | 89 ++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/ta/taguette/package.nix

diff --git a/pkgs/by-name/ta/taguette/package.nix b/pkgs/by-name/ta/taguette/package.nix
new file mode 100644
index 000000000000..b2aa74de8882
--- /dev/null
+++ b/pkgs/by-name/ta/taguette/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenvNoCC,
+  python3Packages,
+  fetchFromGitLab,
+  calibre,
+  runtimeInputs ? [
+    calibre
+  ],
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "taguette";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "remram44";
+    repo = "taguette";
+    tag = "v${version}";
+    hash = "sha256-QoVgc0jJBpJeUiWctFeNc5pBUdQ9sk6DrLERwg58vmE=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "alembic"
+    "bleach"
+    "opentelemetry-api"
+    "redis"
+    "subtitle-parser"
+  ];
+
+  dependencies = with python3Packages; [
+    (alembic.override { sqlalchemy = sqlalchemy_1_4; })
+    beautifulsoup4
+    bleach
+    chardet
+    html5lib
+    jinja2
+    opentelemetry-api
+    prometheus-async
+    prometheus-client
+    redis
+    sentry-sdk
+    sqlalchemy_1_4
+    subtitle-parser
+    tornado
+    xlsxwriter
+  ];
+
+  optional-dependencies = with python3Packages; {
+    mysql = [
+      cryptography
+      pymysql
+    ];
+    otel = [
+      opentelemetry-distro
+      opentelemetry-instrumentation-sqlalchemy
+      opentelemetry-instrumentation-tornado
+    ];
+    postgres = [
+      psycopg2
+    ];
+  };
+
+  # Calibre is needed to convert documents. While it is available on MacOS, it
+  # is only available on Linux via Nix. Therefore, making this as conditional
+  # so that users on MacOS are not blocked by this.
+  postFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    wrapProgram $out/bin/taguette \
+      --suffix PATH : ${lib.makeBinPath runtimeInputs}
+  '';
+
+  pythonImportsCheck = [
+    "taguette"
+  ];
+
+  meta = {
+    description = "Free and open source qualitative research tool";
+    homepage = "https://gitlab.com/remram44/taguette";
+    changelog = "https://gitlab.com/remram44/taguette/-/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "taguette";
+  };
+}
