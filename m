From: "Levi Gross" <levi@levigross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.falconpy: init at v1.4.6
Date: Sun, 15 Dec 2024 22:39:36 +0000
Message-ID: <365455.patch.b7fb92bff767@nixpkgs.nixlore.dev>
In-Reply-To: <365455@nixpkgs.nixlore.dev>
References: <365455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365455/commits/b7fb92bff767e2c359d30b3feed604ebd50bc65a
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/falconpy/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/falconpy/default.nix

diff --git a/pkgs/development/python-modules/falconpy/default.nix b/pkgs/development/python-modules/falconpy/default.nix
new file mode 100644
index 000000000000..3b44df20b090
--- /dev/null
+++ b/pkgs/development/python-modules/falconpy/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "falconpy";
+  version = "v1.4.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CrowdStrike";
+    repo = "falconpy";
+    tag = version;
+    hash = "sha256-boebQI//NenEqctQbEdxiXKU3/07C6jVzWVHecmJjPk=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "falconpy" ];
+
+  meta = {
+    description = "The CrowdStrike Falcon SDK for Python";
+    homepage = "https://github.com/CrowdStrike/falconpy";
+    changelog = "https://github.com/CrowdStrike/falconpy/releases/tag/${version}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ levigross ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7544beb631a..38c680d6de8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4422,6 +4422,8 @@ self: super: with self; {
 
   falcon = callPackage ../development/python-modules/falcon { };
 
+  falconpy = callPackage ../development/python-modules/falconpy { };
+
   faraday-agent-parameters-types = callPackage ../development/python-modules/faraday-agent-parameters-types { };
 
   faraday-plugins = callPackage ../development/python-modules/faraday-plugins { };
