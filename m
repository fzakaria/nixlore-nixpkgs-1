From: "liam-murphy14" <liam.murphy137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sat, 30 Dec 2023 22:53:06 +0000
Message-ID: <277808.patch.f6e856666663@nixpkgs.nixlore.dev>
In-Reply-To: <277808@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808/commits/f6e8566666633992662b92868bc91c1ef7ffa93f
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../undetected-chromedriver/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/undetected-chromedriver/default.nix

diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
new file mode 100644
index 000000000000..270b598a57f5
--- /dev/null
+++ b/pkgs/development/python-modules/undetected-chromedriver/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, selenium
+, requests
+, websockets
+}:
+
+buildPythonPackage {
+  pname = "undetected-chromedriver";
+  version = "3.5.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ultrafunkamsterdam";
+    repo = "undetected-chromedriver";
+    rev = "783b8393157b578e19e85b04d300fe06efeef653";
+    hash = "sha256-vQ66TAImX0GZCSIaphEfE9O/wMNflGuGB54+29FiUJE=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [
+    selenium
+    requests
+    websockets
+  ];
+
+  pythonImportsCheck = [
+    "undetected_chromedriver"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/UltrafunkAmsterdam/undetected-chromedriver";
+    changelog = "https://github.com/ultrafunkamsterdam/undetected-chromedriver/blob/master/README.md";
+    license = licenses.gpl3Only;
+    description = ''
+      Selenium.webdriver.Chrome replacement with compatiblity for Brave, and other Chromium based browsers.
+    '';
+    # undetected-chromedriver will attempt to install a compatible chromedriver binary
+    # when undetected-chromedriver.Chrome is instantiated if one is not found in
+    # $PATH or passed explicitly as an argument to the constructor
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with maintainers; [ liammurphy14 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db4076b7e53b..4f3b2ec450ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15531,6 +15531,8 @@ self: super: with self; {
 
   uncompyle6 = callPackage ../development/python-modules/uncompyle6 { };
 
+  undetected-chromedriver = callPackage ../development/python-modules/undetected-chromedriver { };
+
   unearth = callPackage ../development/python-modules/unearth { };
 
   unicodecsv = callPackage ../development/python-modules/unicodecsv { };
