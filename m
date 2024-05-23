From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.locust: init at 2.28.0
Date: Thu, 23 May 2024 07:11:00 +0000
Message-ID: <313895.patch.732ab13a2937@nixpkgs.nixlore.dev>
In-Reply-To: <313895@nixpkgs.nixlore.dev>
References: <313895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313895/commits/732ab13a2937824fc27b3ba7efe77723afaffcad
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/locust/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/locust/default.nix

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
new file mode 100644
index 000000000000..9c1dc067d05e
--- /dev/null
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "locust";
+  version = "2.28.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "locustio";
+    repo = "locust";
+    rev = version;
+    hash = "sha256-xy4k2stZY1JAxOtyHWfE2KlPAGufTP0un0Pol3Akysg=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.setuptools-scm
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    configargparse
+    flask
+    flask-cors
+    flask-login
+    gevent
+    geventhttpclient
+    msgpack
+    psutil
+    pyzmq
+    requests
+    tomli
+    werkzeug
+  ];
+
+  meta = with lib; {
+    description = "Write scalable load tests in plain Python";
+    homepage = "https://github.com/locustio/locust";
+    changelog = "https://github.com/locustio/locust/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "locust";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c36921da991d..175866d0fa95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6982,6 +6982,8 @@ self: super: with self; {
 
   lockfile = callPackage ../development/python-modules/lockfile { };
 
+  locust = callPackage ../development/python-modules/locust { };
+
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
   logbook = callPackage ../development/python-modules/logbook { };
