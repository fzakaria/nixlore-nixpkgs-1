From: "Levi Gross" <levi@levigross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Wed, 11 Dec 2024 19:33:53 +0000
Message-ID: <364328.patch.ad253f9d6731@nixpkgs.nixlore.dev>
In-Reply-To: <364328@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328/commits/ad253f9d6731003d90c367daa8043b8105fbf65b
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/splunk-sdk/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/splunk-sdk/default.nix

diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
new file mode 100644
index 000000000000..0a486725425a
--- /dev/null
+++ b/pkgs/development/python-modules/splunk-sdk/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  deprecation,
+}:
+
+buildPythonPackage rec {
+  pname = "splunk-sdk";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "splunk";
+    repo = "splunk-sdk-python";
+    tag = version;
+    hash = "sha256-N+QQ4DSkx7yakROhcJ2ISXPWFa7BXDeSUULNquhDPrg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ deprecation ];
+
+  pythonImportsCheck = [ "splunklib" ];
+
+  meta = {
+    description = "The Splunk Enterprise Software Development Kit (SDK) for Python";
+    homepage = "https://github.com/splunk/splunk-sdk-python";
+    changelog = "https://github.com/splunk/splunk-sdk-python/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ levigross ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6db89daf2769..3a75d4ea955c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15233,6 +15233,8 @@ self: super: with self; {
 
   splinter = callPackage ../development/python-modules/splinter { };
 
+  splunk-sdk = callPackage ../development/python-modules/splunk-sdk { };
+
   spotifyaio = callPackage ../development/python-modules/spotifyaio { };
 
   spotipy = callPackage ../development/python-modules/spotipy { };
