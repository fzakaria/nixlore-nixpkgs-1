From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.pyytlounge: 2.0.0
Date: Thu, 09 May 2024 10:45:02 +0000
Message-ID: <310308.patch.6e9b26f23a29@nixpkgs.nixlore.dev>
In-Reply-To: <310308@nixpkgs.nixlore.dev>
References: <310308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310308/commits/6e9b26f23a29bfef09ff3a662b867d9b95bdd1e4
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyytlounge/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyytlounge/default.nix

diff --git a/pkgs/development/python-modules/pyytlounge/default.nix b/pkgs/development/python-modules/pyytlounge/default.nix
new file mode 100644
index 000000000000..0a544b56f8d7
--- /dev/null
+++ b/pkgs/development/python-modules/pyytlounge/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, python3
+, pythonOlder
+, fetchFromGitHub
+, hatchling
+, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "pyytlounge";
+  version = "2.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "FabioGNR";
+    repo = "pyytlounge";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4vV0Ip9qzihfCnaMU/XKPVxvA3KbfO+3dpo/rmolZ6c=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "pyytlounge" ];
+
+  meta = with lib; {
+    description = "YouTube Lounge API wrapper";
+    homepage = "https://github.com/FabioGNR/pyytlounge";
+    changelog = "https://github.com/FabioGNR/pyytlounge/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ jloyet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b12a7a461c9c..7fdff34afa70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12816,6 +12816,8 @@ self: super: with self; {
 
   pyyardian = callPackage ../development/python-modules/pyyardian { };
 
+  pyytlounge = callPackage ../development/python-modules/pyytlounge { };
+
   pyzabbix = callPackage ../development/python-modules/pyzabbix { };
 
   pyzerproc = callPackage ../development/python-modules/pyzerproc { };
