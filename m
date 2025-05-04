From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twscrape: init at 0.17.0 https://github.com/vladkens/twscrape/releases/tag/v0.17.0
Date: Sun, 04 May 2025 13:43:45 +0000
Message-ID: <404120.patch.93b852d02865@nixpkgs.nixlore.dev>
In-Reply-To: <404120@nixpkgs.nixlore.dev>
References: <404120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404120/commits/93b852d02865d227dbf34203c4bf8604067f2058
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twscrape/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/twscrape/default.nix

diff --git a/pkgs/development/python-modules/twscrape/default.nix b/pkgs/development/python-modules/twscrape/default.nix
new file mode 100644
index 000000000000..bae9ae7adc31
--- /dev/null
+++ b/pkgs/development/python-modules/twscrape/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  aiosqlite,
+  beautifulsoup4,
+  buildPythonPackage,
+  fake-useragent,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  loguru,
+  pyotp,
+  pytestCheckHook,
+  pytest-httpx,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "twscrape";
+  version = "0.17.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "vladkens";
+    repo = "twscrape";
+    tag = "v${version}";
+    hash = "sha256-0j6nE8V0CWTuIHMS+2p5Ncz7d+D6VagjtyfMbQuI8Eg=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [ "beautifulsoup4" ];
+
+  dependencies = [
+    aiosqlite
+    beautifulsoup4
+    fake-useragent
+    httpx
+    loguru
+    pyotp
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-httpx
+  ];
+
+  pythonImportsCheck = [ "twscrape" ];
+
+  meta = {
+    description = "Twitter API scrapper with authorization support.";
+    homepage = "https://github.com/vladkens/twscrape";
+    changelog = "https://github.com/vladkens/twscrape/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f11a62418960..88f6c0fc78a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17799,6 +17799,8 @@ self: super: with self; {
 
   twofish = callPackage ../development/python-modules/twofish { };
 
+  twscrape = callPackage ../development/python-modules/twscrape { };
+
   txaio = callPackage ../development/python-modules/txaio { };
 
   txamqp = callPackage ../development/python-modules/txamqp { };
