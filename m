From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python311Packages.anonymizeip: init at 1.0.0
Date: Thu, 02 May 2024 23:21:46 +0000
Message-ID: <308647.patch.e9f61251ce50@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/e9f61251ce5084cd6ff689d965db5fcbe6b68db9
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anonymizeip/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/anonymizeip/default.nix

diff --git a/pkgs/development/python-modules/anonymizeip/default.nix b/pkgs/development/python-modules/anonymizeip/default.nix
new file mode 100644
index 000000000000..5ef85ad38aab
--- /dev/null
+++ b/pkgs/development/python-modules/anonymizeip/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "anonymizeip";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "samuelmeuli";
+    repo = "anonymize-ip";
+    rev = "v${version}";
+    hash = "sha256-54q2R14Pdnw4FAmBufeq5NozsqC7C4W6QQPcjTSkM48=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "anonymizeip" ];
+
+  meta = {
+    description = "Python library for anonymizing IP addresses";
+    homepage = "https://github.com/samuelmeuli/anonymize-ip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "anonymizeip";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 960a53e4f1e0..871185519964 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -557,6 +557,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  anonymizeip = callPackage ../development/python-modules/anonymizeip { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
