From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.steamfiles: init at 0-unstable-2020-10-24
Date: Thu, 18 Apr 2024 01:32:19 +0000
Message-ID: <304943.patch.05aa7993a01d@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943/commits/05aa7993a01d2c382ec4715c47745e637d1560fd
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steamfiles/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/steamfiles/default.nix

diff --git a/pkgs/development/python-modules/steamfiles/default.nix b/pkgs/development/python-modules/steamfiles/default.nix
new file mode 100644
index 000000000000..7b597864ebc4
--- /dev/null
+++ b/pkgs/development/python-modules/steamfiles/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  protobuf,
+  protobuf3-to-dict,
+}:
+buildPythonPackage {
+  pname = "steamfiles";
+  version = "0-unstable-2020-10-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "twstagg";
+    repo = "steamfiles";
+    rev = "18bb08d5ff8b0e36d4cc14453deaf58d721339e4";
+    hash = "sha256-CRzX4mKvBVYC0ayu2bq6aAzhAWPW0m737cw1gfBRj7U=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    protobuf
+    protobuf3-to-dict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = ["steamfiles"];
+
+  meta = with lib; {
+    description = "Python library for parsing the most common Steam file formats";
+    homepage = "https://github.com/twstagg/steamfiles";
+    license = licenses.mit;
+    maintainers = with maintainers; [vinnymeller];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e93fde4eb474..ef1464b3ccba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14474,6 +14474,8 @@ self: super: with self; {
 
   steam = callPackage ../development/python-modules/steam { };
 
+  steamfiles = callPackage ../development/python-modules/steamfiles { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steamship = callPackage ../development/python-modules/steamship { };
