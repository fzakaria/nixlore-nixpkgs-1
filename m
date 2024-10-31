From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.timeloop: init at 1.0.2
Date: Thu, 31 Oct 2024 04:51:46 +0000
Message-ID: <352534.patch.818961e9747b@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534/commits/818961e9747b4d96d1a5557d4effdb1ab975db1a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timeloop/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/timeloop/default.nix

diff --git a/pkgs/development/python-modules/timeloop/default.nix b/pkgs/development/python-modules/timeloop/default.nix
new file mode 100644
index 000000000000..0ba44830107a
--- /dev/null
+++ b/pkgs/development/python-modules/timeloop/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "timeloop";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sankalpjonn";
+    repo = "timeloop";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HHbhqMH+xN6LRWQe48lDP1A0mwbhK8i0EnATXfxcrQ0=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "timeloop" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Elegant periodic task executor";
+    homepage = "https://github.com/sankalpjonn/timeloop";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca6c1b68d376..d14be329803d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15900,6 +15900,8 @@ self: super: with self; {
 
   timelib = callPackage ../development/python-modules/timelib { };
 
+  timeloop = callPackage ../development/python-modules/timeloop { };
+
   time-machine = callPackage ../development/python-modules/time-machine { };
 
   timeout-decorator = callPackage ../development/python-modules/timeout-decorator { };
