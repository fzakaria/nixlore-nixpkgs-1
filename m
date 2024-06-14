From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adgap: init at unstable-2024-06-01
Date: Fri, 14 Jun 2024 07:12:28 +0000
Message-ID: <319739.patch.83c517d5fa1b@nixpkgs.nixlore.dev>
In-Reply-To: <319739@nixpkgs.nixlore.dev>
References: <319739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319739/commits/83c517d5fa1b0396ab8f42b8d6acd001b24a78cf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adgap/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ad/adgap/package.nix

diff --git a/pkgs/by-name/ad/adgap/package.nix b/pkgs/by-name/ad/adgap/package.nix
new file mode 100644
index 000000000000..c80f0483b251
--- /dev/null
+++ b/pkgs/by-name/ad/adgap/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "adgap";
+  version = "0-unstable-2024-06-01";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AlexandreDecan";
+    repo = "gap";
+    rev = "ae33cfd82779e06327e8178edf4946c8ec2ab92c";
+    hash = "sha256-Tcc22ohYFaZlhUpeKZxVz6s/LvDVNUI5Iz5ufIHJCco=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    dateutil
+    gitpython
+    python-dateutil
+    scipy
+    pandas
+    plotnine
+  ];
+
+  postInstall = ''
+    mv $out/bin/gap $out/bin/adgap
+  '';
+
+  pythonImportsCheck = [ "gap" ];
+
+  meta = {
+    description = "GAP: Forecasting Commit Activity in git Projects";
+    homepage = "https://github.com/AlexandreDecan/gap";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "adgap";
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
